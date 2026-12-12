using System;
using System.Windows;
using System.Windows.Controls;
using Bicycles.Windows;
using System.Collections.Generic;
using System.Linq;
using System.Windows.Input;
namespace Bicycles.Pages
{
    public partial class CatalogPage : Page
    {
        private List<Product> products;
        private bool loadingFilters;

        public CatalogPage()
        {
            loadingFilters = true;
            InitializeComponent();
            products = Core.Products();
            SearchInput.Clear();
            SortInput.ItemsSource = new[] { "По артикулу", "Остаток ↑", "Остаток ↓", "Цена ↑", "Цена ↓", "Скидка ↑", "Скидка ↓" };
            SortInput.SelectedIndex = 0;
            FilterInput.ItemsSource = new[] { "Все диапазоны", "0–11,99 %", "12–18,99 %", "19 % и более" };
            FilterInput.SelectedIndex = 0;
            loadingFilters = false;
            FiltersPanel.Visibility = VisibleWhen(Core.IsStaff);
            OrdersButton.Visibility = VisibleWhen(Core.IsStaff);
            BackButton.Visibility = VisibleWhen(Core.IsStaff);
            AddProductButton.Visibility = VisibleWhen(Core.IsAdministrator);
            EditProductButton.Visibility = VisibleWhen(Core.IsAdministrator);
            DeleteProductButton.Visibility = VisibleWhen(Core.IsAdministrator);
            ApplyFilters();
        }

        private static Visibility VisibleWhen(bool value) => value ? Visibility.Visible : Visibility.Collapsed;

        private void SearchChanged(object sender, TextChangedEventArgs e) => ApplyFilters();
        private void FilterChanged(object sender, SelectionChangedEventArgs e) => ApplyFilters();

        private void ApplyFilters()
        {
            if (loadingFilters || ProductList == null)
                return;
            IEnumerable<Product> result = products;
            if (Core.IsStaff)
            {
                string[] words = SearchInput.Text.Split(new[] { ' ', '\t', '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);
                result = result.Where(p => words.All(word => new[] { p.ProductArticle, p.ProductName, p.Description,
                    p.CategoryName, p.ManufacturerName, p.SupplierName, p.UnitName, p.Photo }
                    .Any(field => field != null && field.IndexOf(word, StringComparison.CurrentCultureIgnoreCase) >= 0)));
                switch (FilterInput.SelectedIndex)
                {
                    case 1: result = result.Where(p => p.Discount < 12); break;
                    case 2: result = result.Where(p => p.Discount >= 12 && p.Discount < 19); break;
                    case 3: result = result.Where(p => p.Discount >= 19); break;
                }
                switch (SortInput.SelectedIndex)
                {
                    case 1: result = result.OrderBy(p => p.StockQuantity); break;
                    case 2: result = result.OrderByDescending(p => p.StockQuantity); break;
                    case 3: result = result.OrderBy(p => p.Price); break;
                    case 4: result = result.OrderByDescending(p => p.Price); break;
                    case 5: result = result.OrderBy(p => p.Discount); break;
                    case 6: result = result.OrderByDescending(p => p.Discount); break;
                }
            }
            var visible = result.ToList();
            ProductList.ItemsSource = visible;
            ResultCount.Text = visible.Count == 0 ? "Товары не найдены" : $"Показано товаров: {visible.Count} из {products.Count}";
        }

        private void ReloadProducts()
        {
            products = Core.Products();
            ApplyFilters();
        }

        private void AddProductClick(object sender, RoutedEventArgs e) => OpenProduct(null);
        private void EditProductClick(object sender, RoutedEventArgs e) => EditSelectedProduct();
        private void ProductDoubleClick(object sender, MouseButtonEventArgs e)
        {
            if (Core.IsAdministrator && e.OriginalSource is DependencyObject source
                && ItemsControl.ContainerFromElement(ProductList, source) is ListBoxItem item && item.Content is Product product)
                OpenProduct(product);
        }

        private void EditSelectedProduct()
        {
            if (!Core.IsAdministrator)
                return;
            if (ProductList.SelectedItem is Product product)
                OpenProduct(product);
            else
                Core.SelectRow("Выберите товар для редактирования.");
        }

        private void OpenProduct(Product product)
        {
            if (!Core.IsAdministrator)
                return;
            Core.Run(() =>
            {
                var editor = new ProductEditor(product) { Owner = Window.GetWindow(this), Icon = Window.GetWindow(this)?.Icon };
                if (editor.ShowDialog() == true)
                    ReloadProducts();
            });
        }

        private void DeleteProductClick(object sender, RoutedEventArgs e)
        {
            if (!Core.IsAdministrator)
                return;
            if (!(ProductList.SelectedItem is Product product))
            {
                Core.SelectRow("Выберите товар для удаления.");
                return;
            }
            if (!Core.Confirm($"Удалить товар «{product.ProductName}»?"))
                return;
            Core.Run(() =>
            {
                Core.DeleteProduct(product.ProductArticle);
                ReloadProducts();
                ProductEditor.RemoveUnusedPhoto(product.Photo);
            });
        }

        private void OrdersClick(object sender, RoutedEventArgs e)
        {
            if (Core.IsStaff)
                Core.Run(() => NavigationService.Navigate(new OrdersPage()));
        }

        private void BackClick(object sender, RoutedEventArgs e)
        {
            if (NavigationService.CanGoBack)
                NavigationService.GoBack();
        }

        private void SignOutClick(object sender, RoutedEventArgs e)
        {
            ((MainWindow)Window.GetWindow(this)).ShowAuth();
        }
    }
}
