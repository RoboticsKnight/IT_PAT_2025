program Swifthaul3_p;

uses
  Forms,
  Swifthaul_u in 'Swifthaul_u.pas' {Form1},
  Swifthaul1_u in 'Swifthaul1_u.pas' {Form2},
  Swifthaul2_u in 'Swifthaul2_u.pas' {Form3},
  Swifthaul3_u in 'Swifthaul3_u.pas' {Form4};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TForm4, Form4);
  Application.Run;
end.
