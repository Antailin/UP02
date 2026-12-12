using System;
using System.Windows;
using System.Windows.Controls;
using Materials.Windows;
using System.Windows.Input;
namespace Materials.Pages
{
    public partial class OrdersPage : Page
    {
        public OrdersPage()
        {
            InitializeComponent();
            ReloadOrders();
            var visibility = Core.IsAdministrator ? Visibility.Visible : Visibility.Collapsed;
            AddOrderButton.Visibility = visibility;
            EditOrderButton.Visibility = visibility;
            DeleteOrderButton.Visibility = visibility;
        }

        private void ReloadOrders() => OrderList.ItemsSource = Core.Orders();
        private void AddOrderClick(object sender, RoutedEventArgs e) => OpenOrder(null);
        private void EditOrderClick(object sender, RoutedEventArgs e)
        {
            if (OrderList.SelectedItem is Order order)
                OpenOrder(order);
            else
                Core.SelectRow("Выберите заказ для редактирования.");
        }

        private void OrderDoubleClick(object sender, MouseButtonEventArgs e)
        {
            if (Core.IsAdministrator && e.OriginalSource is DependencyObject source
                && ItemsControl.ContainerFromElement(OrderList, source) is ListBoxItem item && item.Content is Order order)
                OpenOrder(order);
        }

        private void OpenOrder(Order order)
        {
            if (!Core.IsAdministrator)
                return;
            Core.Run(() =>
            {
                var editor = new OrderEditor(order) { Owner = Window.GetWindow(this), Icon = Window.GetWindow(this)?.Icon };
                if (editor.ShowDialog() == true)
                    ReloadOrders();
            });
        }

        private void DeleteOrderClick(object sender, RoutedEventArgs e)
        {
            if (!Core.IsAdministrator)
                return;
            if (!(OrderList.SelectedItem is Order order))
            {
                Core.SelectRow("Выберите заказ для удаления.");
                return;
            }
            if (!Core.Confirm($"Удалить заказ № {order.OrderId} вместе с его позициями?"))
                return;
            Core.Run(() =>
            {
                Core.DeleteOrder(order.OrderId);
                ReloadOrders();
            });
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
