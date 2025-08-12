program Swifthaul1_p;

uses
  Forms,
  Swifthaul_u in 'Swifthaul_u.pas' {Form1},
  Swifthaul1_u in 'Swifthaul1_u.pas' {Form2};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
