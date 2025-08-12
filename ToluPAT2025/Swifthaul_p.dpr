program Swifthaul_p;

uses
  Forms,
  Swifthaul_u in 'Swifthaul_u.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
