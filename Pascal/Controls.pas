namespace Deck;
interface
uses System, Microsoft.UI.Xaml, Microsoft.UI.Xaml.Controls;
type
  Cockpit = public class(StackPanel)
  private
    fStatus: TextBlock;
    fButton: Button;
    fClicks: Integer;
    method CastOff(sender: Object; args: RoutedEventArgs);
  public
    constructor;
    class method CreateView: StackPanel;
  end;
implementation
class method Cockpit.CreateView: StackPanel;
begin
  exit new Cockpit;
end;

constructor Cockpit;
begin
  inherited constructor;
  Spacing := 16;
  fStatus := new TextBlock;
  fStatus.Text := 'Nepenthe is ready.';
  fStatus.FontSize := 24;
  fButton := new Button;
  fButton.Content := 'Cast off';
  fButton.Click += @CastOff;
  Children.Add(fStatus);
  Children.Add(fButton);
  Console.WriteLine('Oxygene cockpit loaded (v2)');
end;

method Cockpit.CastOff(sender: Object; args: RoutedEventArgs);
begin
  if System.Diagnostics.Debugger.IsAttached then
  if System.Diagnostics.Debugger.IsAttached then
    System.Diagnostics.Debugger.Break;
  inc(fClicks);
  Console.WriteLine('Oxygene click ' + fClicks.ToString);
  fStatus.Text := 'Under way! Hello from Oxygene.';
  fButton.Content := 'Clicks: ' + fClicks.ToString;
end;
end.
