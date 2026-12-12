using System;
using System.Collections.ObjectModel;
using System.Linq;
using System.Windows;

namespace Materials.Windows
{
    public partial class OrderEditor : Window
    {
        private readonly Order order;
        private readonly ObservableCollection<OrderItem> items;

        public OrderEditor(Order order)
        {
            InitializeComponent();
            this.order = order;
            Title = order == null ? "Добавление заказа" : "Редактирование заказа";
            numberRow.Visibility = order == null ? Visibility.Collapsed : Visibility.Visible;
            number.Text = order?.OrderId.ToString() ?? "";
            Core.FillLookup(status, "status", order?.StatusId ?? 2);
            Core.FillLookup(pickup, "pickup", order?.PickupPointId);
            Core.FillLookup(client, "client", order?.ClientId);
            date.SelectedDate = order?.OrderDate ?? DateTime.Today;
            delivery.SelectedDate = order?.DeliveryDate ?? DateTime.Today.AddDays(1);
            code.Text = order?.ReceiveCode.ToString() ?? "";
            article.ItemsSource = Core.Products().Select(p => new
            {
                Article = p.ProductArticle,
                Name = $"{p.ProductArticle} — {p.ProductName}"
            }).ToList();
            items = new ObservableCollection<OrderItem>(order == null ? new OrderItem[0] : Core.OrderItems(order.OrderId).ToArray());
            itemGrid.ItemsSource = items;
        }

        private void SaveClick(object sender, RoutedEventArgs e)
        {
            Core.Run(() =>
            {
                Save();
                DialogResult = true;
            });
        }

        private void AddLine(object sender, RoutedEventArgs e)
        {
            try
            {
                if (!(article.SelectedValue is string value))
                    throw new InvalidOperationException("Выберите артикул товара.");
                if (items.Any(item => item.ProductArticle == value))
                    throw new InvalidOperationException("Эта позиция уже есть. Уберите её и укажите нужное количество.");
                items.Add(new OrderItem { ProductArticle = value, Quantity = Core.Integer(quantity, "Количество", 1) });
            }
            catch (Exception error)
            {
                Core.ShowError(error);
            }
        }

        private void RemoveLine(object sender, RoutedEventArgs e)
        {
            if (itemGrid.SelectedItem is OrderItem item)
                items.Remove(item);
        }

        private void Save()
        {
            if (!date.SelectedDate.HasValue || !delivery.SelectedDate.HasValue)
                throw new InvalidOperationException("Укажите даты заказа и выдачи.");
            if (delivery.SelectedDate < date.SelectedDate)
                throw new InvalidOperationException("Дата выдачи должна быть не раньше даты заказа.");
            if (items.Count == 0)
                throw new InvalidOperationException("Добавьте хотя бы одну позицию заказа.");
            var updated = new Order
            {
                OrderId = order?.OrderId ?? 0,
                StatusId = Core.Selection(status, "Статус"),
                PickupPointId = Core.Selection(pickup, "Пункт выдачи"),
                ClientId = Core.Selection(client, "Получатель"),
                OrderDate = date.SelectedDate.Value,
                DeliveryDate = delivery.SelectedDate.Value,
                ReceiveCode = Core.Integer(code, "Код получения", 1, 999999999)
            };
            Core.SaveOrder(updated, items.ToList(), order == null);
        }
    }
}
