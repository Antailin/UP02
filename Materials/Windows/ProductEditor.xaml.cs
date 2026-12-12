using Microsoft.Win32;
using System;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace Materials.Windows
{
    public partial class ProductEditor : Window
    {
        private readonly Product product;
        private BitmapSource replacement;

        public ProductEditor(Product product)
        {
            InitializeComponent();
            this.product = product;
            Title = product == null ? "Добавление товара" : "Редактирование товара";
            numberRow.Visibility = product == null ? Visibility.Collapsed : Visibility.Visible;
            number.Text = product?.ProductArticle ?? "";
            name.Text = product?.ProductName ?? "";
            description.Text = product?.Description ?? "";
            price.Text = product?.Price.ToString("F2") ?? "";
            stock.Text = (product?.StockQuantity ?? 0).ToString();
            discount.Text = (product?.Discount ?? 0).ToString();
            Core.FillLookup(category, "category", product?.CategoryId);
            Core.FillLookup(manufacturer, "manufacturer", product?.ManufacturerId);
            Core.FillLookup(supplier, "supplier", product?.SupplierId);
            Core.FillLookup(unit, "unit", product?.UnitId);
            preview.Source = Core.LoadImage(product?.Photo);
        }

        private void SaveClick(object sender, RoutedEventArgs e)
        {
            Core.Run(() =>
            {
                Save();
                DialogResult = true;
            });
        }

        private void ChoosePhoto(object sender, RoutedEventArgs e)
        {
            var dialog = new OpenFileDialog { Title = "Фотография товара", Filter = "Изображения|*.jpg;*.jpeg;*.png;*.bmp" };
            if (dialog.ShowDialog(this) != true)
                return;
            try
            {
                var image = Core.ReadImage(dialog.FileName);
                double scale = Math.Min(1, Math.Min(300.0 / image.PixelWidth, 200.0 / image.PixelHeight));
                replacement = new TransformedBitmap(image, new ScaleTransform(scale, scale));
                preview.Source = replacement;
            }
            catch (Exception error)
            {
                Core.ShowError(error);
            }
        }

        private void Save()
        {
            string productName = name.Text.Trim();
            if (productName.Length == 0)
                throw new InvalidOperationException("Введите наименование товара.");
            string priceText = price.Text.Trim().Replace('.', ',');
            if (!decimal.TryParse(priceText, NumberStyles.AllowDecimalPoint, CultureInfo.GetCultureInfo("ru-RU"), out decimal amount)
                || amount > 99999999.99m || amount != decimal.Round(amount, 2))
                throw new InvalidOperationException("Введите неотрицательную цену до 99 999 999,99 ₽ с точностью до копеек.");
            var updated = new Product
            {
                ProductArticle = product?.ProductArticle,
                ProductName = productName,
                CategoryId = Core.Selection(category, "Категория"),
                Description = description.Text.Trim(),
                ManufacturerId = Core.Selection(manufacturer, "Производитель"),
                SupplierId = Core.Selection(supplier, "Поставщик"),
                UnitId = Core.Selection(unit, "Единица измерения"),
                Price = amount,
                StockQuantity = Core.Integer(stock, "Количество", 0),
                Discount = Core.Integer(discount, "Скидка", 0, 100),
                Photo = product?.Photo
            };
            string savedPath = null;
            try
            {
                if (replacement != null)
                {
                    updated.Photo = Guid.NewGuid().ToString("N") + ".png";
                    savedPath = Path.Combine(Core.ImageDirectory, updated.Photo);
                    var encoder = new PngBitmapEncoder();
                    encoder.Frames.Add(BitmapFrame.Create(replacement));
                    using (var stream = File.Create(savedPath))
                        encoder.Save(stream);
                }
                Core.SaveProduct(updated, product == null);
            }
            catch
            {
                if (savedPath != null)
                    TryDelete(savedPath);
                throw;
            }
            if (replacement != null)
                RemoveUnusedPhoto(product?.Photo);
        }

        internal static void RemoveUnusedPhoto(string photo)
        {
            if (string.IsNullOrWhiteSpace(photo))
                return;
            string fileName = Path.GetFileName(photo);
            if (new[] { "logo.png", "icon.png", "icon.jpg", "icon.ico", "picture.png" }
                .Contains(fileName, StringComparer.OrdinalIgnoreCase))
                return;
            try
            {
                if (!Core.Products().Any(p => string.Equals(Path.GetFileName(p.Photo), fileName, StringComparison.OrdinalIgnoreCase)))
                    TryDelete(Path.Combine(Core.ImageDirectory, fileName));
            }
            catch (Exception error)
            {
                MessageBox.Show("Данные сохранены. Прежняя фотография осталась в папке приложения.\n" + error.GetBaseException().Message,
                    "Фотография", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private static void TryDelete(string path)
        {
            try
            {
                File.Delete(path);
            }
            catch (IOException error)
            {
                MessageBox.Show(error.Message, "Файл фотографии", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
            catch (UnauthorizedAccessException error)
            {
                MessageBox.Show(error.Message, "Файл фотографии", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }
    }
}
