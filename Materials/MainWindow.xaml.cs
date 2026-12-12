using System.Windows;
using System.Windows.Controls;
using System.Windows.Navigation;
using Materials.Pages;

namespace Materials
{
    public partial class MainWindow : Window
    {
        private bool clearHistory;

        public MainWindow()
        {
            InitializeComponent();
            ShopTitle.Text = Core.Title;
            ShopLogo.Source = Core.LoadImage("logo.png");
            Icon = Core.LoadImage("icon.ico");
            ShowAuth();
        }

        internal void ShowAuth()
        {
            Core.SignOut();
            clearHistory = true;
            MainFrame.Navigate(new AuthPage());
        }

        internal void OpenHome(Page page)
        {
            clearHistory = true;
            MainFrame.Navigate(page);
        }

        private void PageChanged(object sender, NavigationEventArgs e)
        {
            if (!(e.Content is Page page))
                return;
            Title = $"{page.Title} | {Core.Title}";
            SessionLabel.Text = page is AuthPage ? "" : Core.UserName;
            if (clearHistory)
            {
                clearHistory = false;
                while (MainFrame.RemoveBackEntry() != null)
                {
                }
            }
        }
    }
}
