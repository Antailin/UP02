using System;
using System.Windows;
using System.Windows.Controls;
using Materials.Windows;

namespace Materials.Pages
{
    public partial class ManagerPage : Page
    {
        public ManagerPage()
        {
            InitializeComponent();
        }

        private void ProductsClick(object sender, RoutedEventArgs e)
        {
            Core.Run(() => NavigationService.Navigate(new CatalogPage()));
        }

        private void OrdersClick(object sender, RoutedEventArgs e)
        {
            Core.Run(() => NavigationService.Navigate(new OrdersPage()));
        }

        private void SignOutClick(object sender, RoutedEventArgs e)
        {
            ((MainWindow)Window.GetWindow(this)).ShowAuth();
        }
    }
}
