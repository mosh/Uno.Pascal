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
  var stream := System.Reflection.Assembly.GetExecutingAssembly().GetManifestResourceStream('Deck.MainPage.xaml');
  if stream = nil then raise new InvalidOperationException('Missing embedded MainPage.xaml');
  var layout: StackPanel;
  using reader := new System.IO.StreamReader(stream) do begin
    layout := Microsoft.UI.Xaml.Markup.XamlReader.Load(reader.ReadToEnd()) as StackPanel;
  end;
  fStatus := layout.FindName('StatusText') as TextBlock;
  fButton := layout.FindName('CastOffButton') as Button;
  if (fStatus = nil) or (fButton = nil) then
    raise new InvalidOperationException('MainPage.xaml requires StatusText and CastOffButton');
  fButton.Click += @CastOff;
  Children.Add(layout);
  Console.WriteLine('Loaded MainPage.xaml');
end;

method Cockpit.CastOff(sender: Object; args: RoutedEventArgs);
begin
  if System.Diagnostics.Debugger.IsAttached then
    System.Diagnostics.Debugger.Break;
  inc(fClicks);
  Console.WriteLine('Oxygene click ' + fClicks.ToString);
  fStatus.Text := 'Under way! Hello from Oxygene.';
  fButton.Content := 'Clicks: ' + fClicks.ToString;
end;
end.
