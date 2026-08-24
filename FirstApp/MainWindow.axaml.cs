using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Media;

namespace FirstApp;

public partial class MainWindow : Window
{
    public MainWindow()
    {
        InitializeComponent();
        Loaded += OnWindowLoaded;
    }

    public void clickMeHandler(object sender, RoutedEventArgs e)
    {
        message.Text =
            message.Text == "Button Clicked"
                ? "Box with a drop shadow"
                : "Button Clicked";
    }

    private void OnWindowLoaded(object? sender, RoutedEventArgs e)
    {
        // Code to run when the window is loaded.
    }

    private void TextBox_TextChanged(object? sender, TextChangedEventArgs e)
    {
        btn_CoolDown.IsEnabled = true;
    }

    private void LimitUse_IsCheckedChanged(object? sender, RoutedEventArgs e)
    {
        if (sender is not CheckBox checkBox) return;
        tb_memory.IsReadOnly = checkBox.IsChecked == true;
    }

    private void Gray_IsCheckedChanged(object? sender, RoutedEventArgs e)
    {
        if (sender is not CheckBox checkBox) return;

        if (checkBox.IsChecked == true)
        {
            tb_memory.Background = Brushes.LightGray;
        }
        else
        {
            tb_memory.ClearValue(BackgroundProperty);
        }
    }
}
