namespace Deck;
interface
uses System, Microsoft.UI.Xaml, Uno.UI.Hosting;
type
  Voyage = public class(Application)
  private
    fWindow: Window;
  protected
    method OnLaunched(args: LaunchActivatedEventArgs); override;
  public
    constructor;
    [STAThread]
    class method Main;
  end;
implementation
constructor Voyage;
begin
  inherited constructor;
  // Equivalent of the WinUI resources merged in the original App.xaml.
  Resources.MergedDictionaries.Add(new Microsoft.UI.Xaml.Controls.XamlControlsResources);
  Console.WriteLine('WinUI control resources loaded');
end;

method Voyage.OnLaunched(args: LaunchActivatedEventArgs);
begin
  var panel := Cockpit.CreateView;
  panel.HorizontalAlignment := HorizontalAlignment.Center;
  panel.VerticalAlignment := VerticalAlignment.Center;
  fWindow := new Window;
  fWindow.Title := 'Nepenthe | Oxygene';
  fWindow.Content := panel;
  fWindow.Activate;
end;

class method Voyage.Main;
begin
  Console.WriteLine('Oxygene startup');
  // Mirror Uno 7 module initialization when building without Uno.Sdk.
  var icu := System.Type.GetType('Microsoft.UI.Xaml.Documents.UnicodeText+ICU, Uno.UI', true);
  var initialize := icu.GetMethod('SetDataAssembly', System.Reflection.BindingFlags.Public or System.Reflection.BindingFlags.Static);
  if initialize = nil then raise new MissingMethodException('Uno ICU SetDataAssembly');
  initialize.Invoke(nil, [System.Reflection.Assembly.GetExecutingAssembly()]);
  Console.WriteLine('Uno ICU initialized');
  var builder := UnoPlatformHostBuilder.Create();
  builder.App(()->new Voyage());
  {$IFDEF WIN32_HOST}
  builder.UseWin32();
  {$ELSE}
  builder.UseMacOS();
  {$ENDIF}
  var host := builder.Build();
  Console.WriteLine('Uno host built');
  if Environment.GetEnvironmentVariable('NEPENTHE_CHECK') = '1' then exit;
  host.Run();
end;
end.
