program Swifthaul6_p;

uses
  Forms,
  Swifthaul_u in 'Swifthaul_u.pas' {frmLogin},
  Swifthaul1_u in 'Swifthaul1_u.pas' {frmSignUp},
  Swifthaul2_u in 'Swifthaul2_u.pas' {frmProductListing},
  Swifthaul3_u in 'Swifthaul3_u.pas' {frmAdminPanel},
  Swifthaul4_u in 'Swifthaul4_u.pas' {frmSupplyMenu},
  conSwifthaulDB_u in 'conSwifthaulDB_u.pas' {dbmSwifthaulDB: TDataModule},
  Swifthaul5_u in 'Swifthaul5_u.pas' {frmCheckout},
  Swifthaul6_u in 'Swifthaul6_u.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(TfrmSignUp, frmSignUp);
  Application.CreateForm(TfrmProductListing, frmProductListing);
  Application.CreateForm(TfrmAdminPanel, frmAdminPanel);
  Application.CreateForm(TfrmSupplyMenu, frmSupplyMenu);
  Application.CreateForm(TdbmSwifthaulDB, dbmSwifthaulDB);
  Application.CreateForm(TfrmCheckout, frmCheckout);
  Application.CreateForm(TfrmCargoPg, frmCargoPg);
  Application.Run;
end.
