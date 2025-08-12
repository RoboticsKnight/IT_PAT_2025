unit Swifthaul3_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls, StdCtrls, Grids, DBGrids, DB, conSwifthaulDB_u;

type
  TfrmAdminPanel = class(TForm)
    Button2: TButton;
    Button3: TButton;
    Button6: TButton;
    cmbDatabase: TComboBox;
    dbgAdminPanel: TDBGrid;
    edtAge: TEdit;
    edtID: TEdit;
    edtUsername: TEdit;
    edtUserType: TEdit;
    edtEmail: TEdit;
    edtPassword: TEdit;
    edtJoinDate: TEdit;
    edtUDeleted: TEdit;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    lblDatabase: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    tImage: tImage;
    pnlUsers: TPanel;
    pnlProducts: TPanel;
    Label2: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    edtProductID: TEdit;
    edtPRDeleted: TEdit;
    edtPWidth: TEdit;
    edtUserID: TEdit;
    edtNumSales: TEdit;
    edtPHeight: TEdit;
    edtProduct: TEdit;
    edtPLength: TEdit;
    pnlPackaged: TPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label26: TLabel;
    edtQuantity: TEdit;
    edtDateLoaded: TEdit;
    edtProductID2: TEdit;
    edtCargoID2: TEdit;
    pnlCargo: TPanel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    edtCargoID: TEdit;
    edtDeliveryStatus: TEdit;
    edtCWidth: TEdit;
    edtUserID3: TEdit;
    edtVehicleID2: TEdit;
    edtCHeight: TEdit;
    edtDateOfShipment: TEdit;
    edtCLength: TEdit;
    pnlVehicles: TPanel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    edtLicensePlate: TEdit;
    edtFuelConsumption: TEdit;
    edtFinalLocation: TEdit;
    edtCategory: TEdit;
    edtVehicleID: TEdit;
    edtFuelAmt: TEdit;
    edtAvgSpeed: TEdit;
    edtInitialLocation: TEdit;
    Label39: TLabel;
    Label40: TLabel;
    edtAvailableSpace: TEdit;
    edtVDeleted: TEdit;
    pnlDatabase: TPanel;
    btnReEnable: TButton;
    dbgQuery: TDBGrid;
    cmbCommands: TComboBox;
    edtCustomCMDs: TEdit;
    chkCustomCMDs: TCheckBox;
    btnCustomCMDs: TButton;
    Label41: TLabel;
    pnlCustomCMDs: TPanel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    procedure FormShow(Sender: TObject);
    procedure cmbDatabaseChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbgAdminPanelCellClick(Column: TColumn);
    procedure Button2Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure btnReEnableClick(Sender: TObject);
    procedure cmbCommandsChange(Sender: TObject);
    procedure chkCustomCMDsClick(Sender: TObject);
    procedure btnCustomCMDsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdminPanel: TfrmAdminPanel;
  arrTables : array[1..5] of string = ('Users', 'Products', 'Packaged', 'Cargo', 'Vehicles');

implementation

uses Swifthaul_u, Swifthaul1_u, Swifthaul2_u, Swifthaul4_u;
{$R *.dfm}

procedure TfrmAdminPanel.btnCustomCMDsClick(Sender: TObject);

var
  sCMD: string;

begin

  sCMD := edtCustomCMDs.Text;
  dbgQuery.Visible := True;

  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.SQL.Text := '' + sCMD + '';
    qryQuery.Open;

  end; // end of with

end;

procedure TfrmAdminPanel.btnReEnableClick(Sender: TObject);
begin

  // ==============================================================================
  // Re-enable button
  // ==============================================================================
  if dbgAdminPanel.DataSource = dbmSwifthaulDB.dscUsers then
  begin

    if dbmSwifthaulDB.tblUsers['Deleted'] = 1 then
    begin

      if MessageDlg(
        'Are you sure you would like to Re-enable this user account?',
        mtConfirmation, mbYesNo, 0) = mrYes then
      begin

        dbmSwifthaulDB.tblUsers.Edit;
        dbmSwifthaulDB.tblUsers['Deleted'] := 0;
        dbmSwifthaulDB.tblUsers.Post;

      end; // Re-enable a user

    end
    else
    begin

      ShowMessage('This user is already active.');

    end; // end of checking if the user is deleted

  end
  else if dbgAdminPanel.DataSource = dbmSwifthaulDB.dscProducts then
  begin

    if dbmSwifthaulDB.tblProducts['Deleted'] = True then
    begin

      if MessageDlg('Are you sure you would like to delete this product?',
        mtConfirmation, mbYesNo, 0) = mrYes then
      begin

        dbmSwifthaulDB.tblProducts.Edit;
        dbmSwifthaulDB.tblProducts['Deleted'] := False;
        dbmSwifthaulDB.tblProducts.Post;

      end; // Re-enable a product
    end
    else
    begin

      ShowMessage('This product is already active.');

    end; // end of checking if the user is deleted

  end
  else if dbgAdminPanel.DataSource = dbmSwifthaulDB.dscVehicles then
  begin

    if dbmSwifthaulDB.tblVehicles['Deleted'] = True then
    begin

      if MessageDlg('Are you sure you would like to delete this vehicle?',
        mtConfirmation, mbYesNo, 0) = mrYes then
      begin

        dbmSwifthaulDB.tblVehicles.Edit;
        dbmSwifthaulDB.tblVehicles['Deleted'] := False;
        dbmSwifthaulDB.tblVehicles.Post;

      end; // Re-enable a vehicle

    end
    else
    begin

      ShowMessage('This vehicle is already active.');

    end; // end of checking if the user is deleted

  end;

end;

procedure TfrmAdminPanel.Button2Click(Sender: TObject);
begin
  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;

end; // end of btnExit clicked

procedure TfrmAdminPanel.Button3Click(Sender: TObject);
begin

  // ==============================================================================
  // Delete button
  // ==============================================================================
  if dbgAdminPanel.DataSource = dbmSwifthaulDB.dscUsers then
  begin

    if dbmSwifthaulDB.tblUsers['Deleted'] = 0 then
    begin

      if MessageDlg('Are you sure you would like to delete this user account?',
        mtConfirmation, mbYesNo, 0) = mrYes then
      begin

        dbmSwifthaulDB.tblUsers.Edit;
        dbmSwifthaulDB.tblUsers['Deleted'] := 1;
        dbmSwifthaulDB.tblUsers.Post;

      end; // Deleting a user
    end
    else
    begin

      ShowMessage('This user is already deleted.');

    end; // end of checking if the user is not deleted

  end
  else if dbgAdminPanel.DataSource = dbmSwifthaulDB.dscProducts then
  begin

    if dbmSwifthaulDB.tblProducts['Deleted'] = 0 then
    begin

      if MessageDlg('Are you sure you would like to delete this product?',
        mtConfirmation, mbYesNo, 0) = mrYes then
      begin

        dbmSwifthaulDB.tblProducts.Edit;
        dbmSwifthaulDB.tblProducts['Deleted'] := True;
        dbmSwifthaulDB.tblProducts.Post;

      end; // Deleting a product
    end
    else
    begin

      ShowMessage('This product is already deleted.');

    end; // end of checking if the product is not deleted

  end
  else if dbgAdminPanel.DataSource = dbmSwifthaulDB.dscVehicles then
  begin

    if dbmSwifthaulDB.tblVehicles['Deleted'] = 0 then
    begin

      if MessageDlg('Are you sure you would like to delete this vehicle?',
        mtConfirmation, mbYesNo, 0) = mrYes then
      begin

        dbmSwifthaulDB.tblVehicles.Edit;
        dbmSwifthaulDB.tblVehicles['Deleted'] := True;
        dbmSwifthaulDB.tblVehicles.Post;

      end; // Deleting a vehicle
    end
    else
    begin

      ShowMessage('This vehicle is already deleted.');

    end; // end of checking if the vehicle is not deleted

  end;

end;

procedure TfrmAdminPanel.Button6Click(Sender: TObject);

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

    frmAdminPanel.Hide;

  end; // ask user if they would like to log out of their account

end; // Log out button

procedure TfrmAdminPanel.chkCustomCMDsClick(Sender: TObject);
begin

  // ==============================================================================
  // Check box for custom SQL commands
  // ==============================================================================
  if chkCustomCMDs.Checked then
  begin

    pnlCustomCMDs.Visible := True;
    edtCustomCMDs.Text := '';

  end
  else
  begin

    pnlCustomCMDs.Visible := False;

  end; // end of if the check box for custom commands is checked

end;

procedure TfrmAdminPanel.cmbCommandsChange(Sender: TObject);
begin

  // ==============================================================================
  // Combo box for default SQL commands
  // ==============================================================================
  dbgQuery.Visible := True;

  case cmbCommands.ItemIndex of

    0: // Active users
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text := 'SELECT * FROM tblUsers WHERE Deleted=False';
          qryQuery.Open;

        end; // end of with

      end;
    1: // inactive users
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text := 'SELECT * FROM tblUsers WHERE Deleted=True';
          qryQuery.Open;

        end; // end of with

      end;
    2: // Customers
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblUsers WHERE UserType=''Customer''';
          qryQuery.Open;

        end; // end of with

      end;
    3: // Suppliers
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblUsers WHERE UserType=''Supplier''';
          qryQuery.Open;

        end; // end of with

      end;
    4: // Admins
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblUsers WHERE UserType=''Admin''';
          qryQuery.Open;

        end; // end of with

      end;
    5: // Active Products
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text := 'SELECT * FROM tblProducts WHERE Deleted=False';
          qryQuery.Open;

        end; // end of with

      end;
    6: // Inactive Products
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text := 'SELECT * FROM tblProducts WHERE Deleted=True';
          qryQuery.Open;

        end; // end of with

      end;
    7: // Sales Ranking
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblProducts ORDER BY NumberOfSales DESC';
          qryQuery.Open;

        end; // end of with

      end;
    8: // Cargo in Transit
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblCargo WHERE DeliveryStatus=''In Transit''';
          qryQuery.Open;

        end; // end of with

      end;
    9: // Cargo Delayed
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblCargo WHERE DeliveryStatus=''Delayed''';
          qryQuery.Open;

        end; // end of with

      end;
    10: // Cargo Cancelled
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblCargo WHERE DeliveryStatus=''Cancelled''';
          qryQuery.Open;

        end; // end of with

      end;
    11: // Active Vehicles
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text := 'SELECT * FROM tblVehicles WHERE Deleted=False';
          qryQuery.Open;

        end; // end of with

      end;
    12: // Inactive Vehicles
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text := 'SELECT * FROM tblVehicles WHERE Deleted=True';
          qryQuery.Open;

        end; // end of with

      end;
    13: // Cars
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblVehicles WHERE Category=''Car''';
          qryQuery.Open;

        end; // end of with

      end;
    14: // Boats
      begin

        with dbmSwifthaulDB do
        begin

          qryQuery.Close;
          qryQuery.SQL.Text :=
            'SELECT * FROM tblVehicles WHERE Category=''Boat''';
          qryQuery.Open;

        end; // end of with

      end;

  end; // end of case statement

end;

procedure TfrmAdminPanel.cmbDatabaseChange(Sender: TObject);
begin
  // =============================================================================
  // change DB tables
  // =============================================================================
  dbgQuery.Visible := False;

  case cmbDatabase.ItemIndex of
    0:
      begin

        // Users database
        dbgAdminPanel.DataSource := dbmSwifthaulDB.dscUsers;
        lblDatabase.Caption := 'Users';
        pnlUsers.Visible := True;
        pnlProducts.Visible := False;
        pnlPackaged.Visible := False;
        pnlCargo.Visible := False;
        pnlVehicles.Visible := False;

      end;
    1:
      begin

        // Products database
        dbgAdminPanel.DataSource := dbmSwifthaulDB.dscProducts;
        lblDatabase.Caption := 'Products';
        pnlUsers.Visible := False;
        pnlProducts.Visible := True;
        pnlPackaged.Visible := False;
        pnlCargo.Visible := False;
        pnlVehicles.Visible := False;

      end;
    2:
      begin

        // Packaged database
        dbgAdminPanel.DataSource := dbmSwifthaulDB.dscPackaged;
        lblDatabase.Caption := 'Packaged';
        pnlUsers.Visible := False;
        pnlProducts.Visible := False;
        pnlPackaged.Visible := True;
        pnlCargo.Visible := False;
        pnlVehicles.Visible := False;

      end;
    3:
      begin

        // Cargo database
        dbgAdminPanel.DataSource := dbmSwifthaulDB.dscCargo;
        lblDatabase.Caption := 'Cargo';
        pnlUsers.Visible := False;
        pnlProducts.Visible := False;
        pnlPackaged.Visible := False;
        pnlCargo.Visible := True;
        pnlVehicles.Visible := False;

      end;
    4:
      begin

        // Vehicles database
        dbgAdminPanel.DataSource := dbmSwifthaulDB.dscVehicles;
        lblDatabase.Caption := 'Vehicle';
        pnlUsers.Visible := False;
        pnlProducts.Visible := False;
        pnlPackaged.Visible := False;
        pnlCargo.Visible := False;
        pnlVehicles.Visible := True;

      end;

  end;

end; // end of cmbDatabase change

procedure TfrmAdminPanel.dbgAdminPanelCellClick(Column: TColumn);
begin
  // =============================================================================
  // Users Cell click event
  // =============================================================================

  edtAge.Text := dbmSwifthaulDB.tblUsers['Age'];
  edtID.Text := dbmSwifthaulDB.tblUsers['UserID'];
  edtUsername.Text := dbmSwifthaulDB.tblUsers['Username'];
  edtUserType.Text := dbmSwifthaulDB.tblUsers['UserType'];
  edtEmail.Text := dbmSwifthaulDB.tblUsers['Email'];
  edtPassword.Text := dbmSwifthaulDB.tblUsers['Password'];
  edtJoinDate.Text := dbmSwifthaulDB.tblUsers['DateJoined'];
  if dbmSwifthaulDB.tblUsers['Deleted'] = 0 then
    edtUDeleted.Text := 'False'
  else
    edtUDeleted.Text := 'True';

  // =============================================================================
  // Products Cell click event
  // =============================================================================

  edtProductID.Text := dbmSwifthaulDB.tblProducts['ProductID'];
  edtUserID.Text := dbmSwifthaulDB.tblProducts['UserID'];
  edtProduct.Text := dbmSwifthaulDB.tblProducts['Product'];
  edtPLength.Text := FloatToStrF(dbmSwifthaulDB.tblProducts['Length'], ffFixed,
    8, 2);
  edtPWidth.Text := FloatToStrF(dbmSwifthaulDB.tblProducts['Width'], ffFixed,
    8, 2);
  edtPHeight.Text := FloatToStrF(dbmSwifthaulDB.tblProducts['Height'], ffFixed,
    8, 2);
  edtNumSales.Text := IntToStr(dbmSwifthaulDB.tblProducts['NumberOfSales']);
  edtPRDeleted.Text := dbmSwifthaulDB.tblProducts['Deleted'];

  // =============================================================================
  // Packaged Cell click event
  // =============================================================================

  edtProductID2.Text := dbmSwifthaulDB.tblPackaged['ProductID'];
  edtCargoID2.Text := dbmSwifthaulDB.tblPackaged['CargoID'];
  edtQuantity.Text := dbmSwifthaulDB.tblPackaged['Quantity'];
  edtDateLoaded.Text := dbmSwifthaulDB.tblPackaged['DateLoaded'];

  // =============================================================================
  // Cargo Cell click event
  // =============================================================================

  edtCargoID.Text := dbmSwifthaulDB.tblCargo['CargoID'];
  edtUserID3.Text := dbmSwifthaulDB.tblCargo['UserID'];
  edtVehicleID2.Text := dbmSwifthaulDB.tblCargo['VehicleID'];
  edtDeliveryStatus.Text := dbmSwifthaulDB.tblCargo['DeliveryStatus'];
  edtCLength.Text := dbmSwifthaulDB.tblCargo['Length'];
  edtCWidth.Text := dbmSwifthaulDB.tblCargo['Width'];
  edtCHeight.Text := dbmSwifthaulDB.tblCargo['Height'];
  edtDateOfShipment.Text := dbmSwifthaulDB.tblCargo['DateOfShipment'];

  // =============================================================================
  // Vehicle Cell click event
  // =============================================================================

  edtVehicleID.Text := dbmSwifthaulDB.tblVehicles['VehicleID'];
  edtLicensePlate.Text := dbmSwifthaulDB.tblVehicles['LicensePlate'];
  edtCategory.Text := dbmSwifthaulDB.tblVehicles['Category'];
  edtInitialLocation.Text := dbmSwifthaulDB.tblVehicles['InitialLocation'];
  edtFinalLocation.Text := dbmSwifthaulDB.tblVehicles['FinalLocation'];
  edtAvgSpeed.Text := dbmSwifthaulDB.tblVehicles['VehicleAverageSpeed'];
  edtAvailableSpace.Text := dbmSwifthaulDB.tblVehicles['AvailableSpace'];
  edtFuelAmt.Text := dbmSwifthaulDB.tblVehicles['FuelAmount'];
  edtFuelConsumption.Text := dbmSwifthaulDB.tblVehicles['FuelConsumption'];
  edtVDeleted.Text := dbmSwifthaulDB.tblVehicles['Deleted'];

end;

procedure TfrmAdminPanel.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  // =============================================================================
  // Set combobox details
  // =============================================================================

  for I := 1 to 5 do
  begin

  cmbDatabase.Items.Add(arrTables[I]);

  end;


  {cmbDatabase.Items.Add('Users');
  cmbDatabase.Items.Add('Products');
  cmbDatabase.Items.Add('Packaged');
  cmbDatabase.Items.Add('Cargo');
  cmbDatabase.Items.Add('Vehicles');}

end;

procedure TfrmAdminPanel.FormShow(Sender: TObject);
begin
  // =============================================================================
  // Show DB tables
  // =============================================================================
  cmbDatabase.ItemIndex := 0;
  dbgAdminPanel.DataSource := dbmSwifthaulDB.dscUsers;

  // connect dbgrid to datasource
  dbgQuery.DataSource := dbmSwifthaulDB.dscQuery;

end; // end of on show

end.
