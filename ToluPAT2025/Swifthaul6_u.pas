unit Swifthaul6_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls, StdCtrls, Grids, DBGrids, DB, conSwifthaulDB_u,
  ComCtrls, clsLogin, clsVehicle, clsCargo;

type
  TfrmCargoPg = class(TForm)
    tImage: TImage;
    btnBack: TButton;
    Button6: TButton;
    Button2: TButton;
    dbgDetails: TDBGrid;
    cmbDatabase: TComboBox;
    Label1: TLabel;
    btnEstimatedTime: TButton;
    redDisplay: TRichEdit;
    btnCargoSize: TButton;
    Label4: TLabel;
    Label2: TLabel;
    procedure btnBackClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cmbDatabaseChange(Sender: TObject);
    procedure btnEstimatedTimeClick(Sender: TObject);
    procedure btnCargoSizeClick(Sender: TObject);
    procedure dbgDetailsCellClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCargoPg: TfrmCargoPg;
  arrDatabases : array[1..2] of string;
  objLogin : TLogin;
  objVehicle : TVehicle;
  objCargo : TCargo;

implementation

uses Swifthaul_u, Swifthaul2_u;

{$R *.dfm}

procedure TfrmCargoPg.btnBackClick(Sender: TObject);
begin

frmProductListing.Show;

frmCargoPg.Hide;

end;

procedure TfrmCargoPg.btnCargoSizeClick(Sender: TObject);

var
sCargoID : string;

begin
  // ==============================================================================
  // Button to get details for the size of the cargo
  // ==============================================================================

  sCargoID := dbmSwifthaulDB.qryQuery['CargoID'];

  redDisplay.Clear;

  dbmSwifthaulDB.tblCargo.First;
  while not dbmSwifthaulDB.tblCargo.Eof do
  begin

  if dbmSwifthaulDB.tblCargo['CargoID'] = sCargoID then
  begin

  objCargo := TCargo.Create(dbmSwifthaulDB.tblCargo['CargoID'], dbmSwifthaulDB.tblCargo['UserID'], dbmSwifthaulDB.tblCargo['VehicleID'], dbmSwifthaulDB.tblCargo['DeliveryStatus'], dbmSwifthaulDB.tblCargo['Length'], dbmSwifthaulDB.tblCargo['Width'], dbmSwifthaulDB.tblCargo['Height'], dbmSwifthaulDB.tblCargo['DateOfShipment']);

  redDisplay.Lines.Add('Length: ' + FloatToStr(objCargo.getLength) + 'm');
  redDisplay.Lines.Add('Width: ' + FloatToStr(objCargo.getWidth) + 'm');
  redDisplay.Lines.Add('Height: ' + FloatToStr(objCargo.getHeight) + 'm');
  redDisplay.Lines.Add('Surface area: ' + FloatToStr(objCargo.calcSurfaceArea(objCargo.getLength, objCargo.getWidth, objCargo.getHeight)) + 'm' + #178);

  Break;
  end;//end of looking to see if a record is the one being looked for


  dbmSwifthaulDB.tblCargo.Next;
  end;//end of while not end of tblCargo

end;

procedure TfrmCargoPg.btnEstimatedTimeClick(Sender: TObject);

var
sCargoID, sVehicleID : string;
dCalc : double;

begin

  // ==============================================================================
  // Button to estimate the time for the vehicle to get to the drop of destination
  // ==============================================================================
  dCalc := 0;

  sCargoID := dbmSwifthaulDB.qryQuery['CargoID'];

  redDisplay.Lines.Clear;

  dbmSwifthaulDB.tblCargo.First;
  while not (dbmSwifthaulDB.tblCargo.Eof) do
  begin

  //if dbmSwifthaulDB.tblCargo['UserID'] = objLogin.getUserID then
  if dbmSwifthaulDB.tblCargo['CargoID'] = sCargoID then
  begin

  sVehicleID := dbmSwifthaulDB.tblCargo['VehicleID'];

  dbmSwifthaulDB.tblVehicles.First;
  while not dbmSwifthaulDB.tblVehicles.Eof do
  begin


     objVehicle := TVehicle.Create(dbmSwifthaulDB.tblVehicles['VehicleID'], dbmSwifthaulDB.tblVehicles['LicensePlate'], dbmSwifthaulDB.tblVehicles['Category'], dbmSwifthaulDB.tblVehicles['InitialLocation'], dbmSwifthaulDB.tblVehicles['FinalLocation'], dbmSwifthaulDB.tblVehicles['VehicleAverageSpeed'], dbmSwifthaulDB.tblVehicles['AvailableSpace'], dbmSwifthaulDB.tblVehicles['FuelAmount'], dbmSwifthaulDB.tblVehicles['FuelConsumption'], dbmSwifthaulDB.tblVehicles['Deleted']);

     if objVehicle.getVehicleID = sVehicleID then
     begin

     if ((objVehicle.getInitialLocation = 'South Durban Basin (Durban)') AND (objVehicle.getFinalLocation = 'Papachinos Stoneridge (Gauteng)')) then
     begin

     dCalc := objVehicle.calcEstimatedTime(575, objVehicle.getVehicleAverageSpeed);
     Break;

     end
     else if (objVehicle.getInitialLocation = 'South Durban Basin (Durban)') AND (objVehicle.getFinalLocation = 'V&A Waterfront(Cape Town)') then
     begin

          dCalc := objVehicle.calcEstimatedTime(1594, objVehicle.getVehicleAverageSpeed);
          Break;

     end
     else if (objVehicle.getInitialLocation = 'South Durban Basin (Durban)') AND (objVehicle.getFinalLocation = 'Umhlanga (Durban)') then
     begin

       dCalc := objVehicle.calcEstimatedTime(29.5, objVehicle.getVehicleAverageSpeed);
       Break;

     end
     else if (objVehicle.getInitialLocation = 'Papachinos Stoneridge (Gauteng)') AND (objVehicle.getFinalLocation = 'Umhlanga (Durban)') then
     begin

       dCalc := objVehicle.calcEstimatedTime(575, objVehicle.getVehicleAverageSpeed);
       Break;

     end
     else if (objVehicle.getInitialLocation = 'V&A Waterfront(Cape Town)') AND (objVehicle.getFinalLocation = 'Umhlanga (Durban)') then
     begin

       dCalc := objVehicle.calcEstimatedTime(1642, objVehicle.getVehicleAverageSpeed);
       Break;

     end
     else if (objVehicle.getInitialLocation = 'Port of Shanghai (China)') AND (objVehicle.getFinalLocation = 'Port of Durban (Durban)') then
     begin

       dCalc := objVehicle.calcEstimatedTime(13337, objVehicle.getVehicleAverageSpeed);
       Break;

     end
     else if (objVehicle.getInitialLocation = 'New York Harbour (USA)') AND (objVehicle.getFinalLocation = 'Port of Durban (Durban)') then
     begin

       dCalc := objVehicle.calcEstimatedTime(14430, objVehicle.getVehicleAverageSpeed);
       Break;

     end;

     end;//end of if the vehicles being used are matching

  dbmSwifthaulDB.tblVehicles.Next;
  end;//end of while not end of vehicle

  end;//end of if the user in the cargo table is the same as the loged in user

  dbmSwifthaulDB.tblCargo.Next;
  end;//end of while not end of cargo

  if dCalc < 1 then
begin

dCalc := dCalc * 24;
redDisplay.Lines.Add('On the day of transport it will take ' + FloatToStrF(dCalc, ffFixed, 8, 2) + ' hours to reach the drop off destination.');

end
else
begin

redDisplay.Lines.Add('The estimated time for transport to the drop off destination is ' + FloatToStrF(dCalc, ffFixed, 8, 2) + ' days.');

end;



end;

procedure TfrmCargoPg.Button2Click(Sender: TObject);
begin

  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;


end;

procedure TfrmCargoPg.Button6Click(Sender: TObject);

var
sUsername, sPassword : string;

begin


  // ==============================================================================
  // Log out button
  // ==============================================================================
  if MessageDlg('Are you sure you would like to log out of your account?',
    mtConfirmation, mbYesNo, 0) = mrYes then
  begin

    frmLogin.Show;

    // Change the focus when user leaves
    frmLogin.btnExit.SetFocus;

    //check files to see if the user that was last logged in was remembered for easy log in
  AssignFile(tRememberUser, 'RememberUser.txt');
  Reset(tRememberUser);

  Readln(tRememberUser, sUsername);

  if (sUsername = 'e') OR (sUsername = '') then
  begin

      // Clear user details
    frmLogin.edtUsername.Text := 'Username';
    frmLogin.edtPassword.Text := 'Password';
    frmLogin.edtPassword.PasswordChar := #0; // sets password box to show text
    frmLogin.imgPassVisability.Picture.LoadFromFile('ShowPasswordIcon.jpg');


  end
  else
  begin

    frmLogin.edtPassword.PasswordChar := '*'; // sets password box to hidden
    frmLogin.imgPassVisability.Picture.LoadFromFile('HidePasswordIcon.jpg');
    // Readln(tRememberUser, sUsername);
    Readln(tRememberUser, sPassword);

    frmLogin.edtUsername.Text := sUsername;
    frmLogin.edtPassword.Text := sPassword;
    frmLogin.chkRememberLogin.Checked := true;

  end;

    frmCargoPg.Hide;

  end; // ask user if they would like to log out of their account


end;

procedure TfrmCargoPg.cmbDatabaseChange(Sender: TObject);
begin
  // =============================================================================
  // Combo box to change between queried DB tables
  // =============================================================================

case cmbDatabase.ItemIndex of

0:
begin

  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.SQL.Text :=
      'SELECT CargoID, DeliveryStatus, Length, Width, Height, DateOfShipment FROM tblCargo WHERE UserID=''' + objLogin.getUserID + '''';
    qryQuery.Open;

  end;

end;//end of item 1

1:
begin

  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.SQL.Text :=
      'SELECT Product, Quantity, SUM(Price * Quantity) AS TotalPrice FROM tblPackaged, tblProducts, tblCargo WHERE tblCargo.CargoID=tblPackaged.CargoID AND tblPackaged.ProductID=tblProducts.ProductID AND tblCargo.UserID=''' + objLogin.getUserID + '''  GROUP BY Product, Quantity';
    qryQuery.Open;

  end;

end;//end of item 2

end;

end;

procedure TfrmCargoPg.dbgDetailsCellClick(Column: TColumn);
begin
  // =============================================================================
  // When a cell is clicked
  // =============================================================================

  objCargo := TCargo.Create(dbmSwifthaulDB.tblCargo['CargoID'], dbmSwifthaulDB.tblCargo['UserID'], dbmSwifthaulDB.tblCargo['VehicleID'], dbmSwifthaulDB.tblCargo['DeliveryStatus'], dbmSwifthaulDB.tblCargo['Length'], dbmSwifthaulDB.tblCargo['Width'], dbmSwifthaulDB.tblCargo['Height'], dbmSwifthaulDB.tblCargo['DateOfShipment']);

end;

procedure TfrmCargoPg.FormShow(Sender: TObject);
var
  I: Integer;
begin
  // =============================================================================
  // When the form is initially shown
  // =============================================================================

arrDatabases[1] := 'My cargo';
arrDatabases[2] := 'Purchased products';

redDisplay.Clear;

// Setting up the combo box
  cmbDatabase.Height := 2;

  cmbDatabase.Clear;

  for I := 1 to Length(arrDatabases) do
  begin

  cmbDatabase.Items.Add(arrDatabases[I]);

  end;

  cmbDatabase.ItemIndex := 0;

  // ===========================================
  // Show DB tables
  // ===========================================

  //dbgDetails.DataSource := dbmSwifthaulDB.dscUsers;

    objLogin := TLogin.Create(dbmSwifthaulDB.tblUsers['UserID'],
    dbmSwifthaulDB.tblUsers['Username'], dbmSwifthaulDB.tblUsers['Age'],
    dbmSwifthaulDB.tblUsers['UserType'], dbmSwifthaulDB.tblUsers['Password'],
    dbmSwifthaulDB.tblUsers['Email'], dbmSwifthaulDB.tblUsers['DateJoined'],
    dbmSwifthaulDB.tblUsers['Deleted']);

  // connect dbgrid to datasource
  //dbgQuery.DataSource := dbmSwifthaulDB.dscQuery;
  dbgDetails.DataSource := dbmSwifthaulDB.dscQuery;

  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.SQL.Text :=
      'SELECT CargoID, DeliveryStatus, Length, Width, Height, DateOfShipment FROM tblCargo WHERE UserID=''' + objLogin.getUserID + '''';
    qryQuery.Open;

  end;


end;

end.
