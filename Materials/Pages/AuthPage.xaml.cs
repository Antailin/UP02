using System;
using System.Windows;
using System.Windows.Controls;
using Materials.Windows;

namespace Materials.Pages
{
    public partial class AuthPage : Page
    {
        public AuthPage()
        {
            InitializeComponent();
            Loaded += (sender, e) => LoginInput.Focus();
        }

        private void SignInClick(object sender, RoutedEventArgs e)
        {
            string login = LoginInput.Text.Trim();
            string password = PasswordInput.Password;
            if (login.Length == 0 || password.Length == 0)
            {
                Core.ShowError(new InvalidOperationException("Введите логин и пароль или продолжите как гость."));
                return;
            }
            Core.Run(() =>
            {
                if (!Core.Authenticate(login, password))
                {
                    PasswordInput.Clear();
                    PasswordInput.Focus();
                    throw new InvalidOperationException("Логин или пароль неверен. Проверьте раскладку и повторите вход.");
                }
                OpenHome();
            });
        }

        private void GuestClick(object sender, RoutedEventArgs e)
        {
            Core.SignOut();
            Core.Run(OpenHome);
        }

        private void OpenHome()
        {
            Page page;
            switch (Core.CurrentRole)
            {
                case Role.Administrator:
                    page = new AdminPage();
                    break;
                case Role.Manager:
                    page = new ManagerPage();
                    break;
                default:
                    page = new CatalogPage();
                    break;
            }
            ((MainWindow)Window.GetWindow(this)).OpenHome(page);
        }
    }
}
