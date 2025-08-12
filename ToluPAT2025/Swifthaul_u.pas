unit Swifthaul_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, jpeg, ExtCtrls, Swifthaul1_u, conSwifthaulDB_u;

type
  TfrmLogin = class(TForm)
    btnLogin: TButton;
    btnExit: TButton;
    edtUsername: TEdit;
    edtPassword: TEdit;
    imgPassVisability: TImage;
    lblSignUp: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    TImage: TImage;
    imgLogo: TImage;
    chkRememberLogin: TCheckBox;
    procedure lblSignUpClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure imgPassVisabilityClick(Sender: TObject);
    procedure edtPasswordClick(Sender: TObject);
    procedure edtPasswordExit(Sender: TObject);
    procedure edtUsernameClick(Sender: TObject);
    procedure edtUsernameExit(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;
  tRememberUser, tUserLog: TextFile;

implementation

// connected forms
Uses Swifthaul2_u, Swifthaul3_u, Swifthaul4_u;
// NOTE TO SELF: Swifthaul1_u is in the first uses, can't put these there due to an error
{$R *.dfm}

procedure TfrmLogin.btnExitClick(Sender: TObject);
begin
  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;

end; // end of btnExit clicked

procedure TfrmLogin.edtUsernameClick(Sender: TObject);
begin
  // ==============================================================================
  // Set username edit box
  // ==============================================================================
  if edtUsername.Text = 'Username' then
  begin

    edtUsername.Text := '';

  end; // end of if

end; // end of edtUsername clicked

procedure TfrmLogin.edtUsernameExit(Sender: TObject);
begin
  // ==============================================================================
  // reset username edit box when clicked out
  // ==============================================================================
  if edtUsername.Text = '' then
  begin

    edtUsername.Text := 'Username';

  end; // end of if

end;

procedure TfrmLogin.FormCreate(Sender: TObject);

var
  sLine, sUsername, sPassword: string;

begin
  // ==============================================================================
  // When the form is initially created
  // ==============================================================================

  if (FileExists('RememberUser.txt') <> True) AND (FileExists('Suppliers.txt') <> True) AND (FileExists('UserLog.txt') <> True) then
  begin
  ShowMessage('One or more file is missing');
  Exit;
  end;


  // check files to see if the user that was last logged in was remembered for easy log in
  AssignFile(tRememberUser, 'RememberUser.txt');
  Reset(tRememberUser);

  Readln(tRememberUser, sUsername);

  if (sUsername = 'e') OR (sUsername = '') then
  begin

  end
  else
  begin

    edtPassword.PasswordChar := '*'; // sets password box to hidden
    imgPassVisability.Picture.LoadFromFile('HidePasswordIcon.jpg');
    // Readln(tRememberUser, sUsername);
    Readln(tRememberUser, sPassword);

    edtUsername.Text := sUsername;
    edtPassword.Text := sPassword;
    chkRememberLogin.Checked := true;

  end;

end;

// end of edtUsername Exit

procedure TfrmLogin.btnLoginClick(Sender: TObject);

var
  sEnteredUsername, sEnteredPassword, sUserType, sID: string;
  bFound, bRightPassword: boolean;
  iDeleted: integer;

  sSupplierCompany, sLine : string;

begin
  // ==============================================================================
  // Login button
  // ==============================================================================

  sEnteredUsername := edtUsername.Text;
  sEnteredPassword := edtPassword.Text;

  iDeleted := 0;

  bFound := False;
  bRightPassword := False;

  // AssignFile(tRememberUser, 'RememberUser.txt');
  AssignFile(tUserLog, 'UserLog.txt');
  Rewrite(tRememberUser);

  dbmSwifthaulDB.tblUsers.First;
  while (not dbmSwifthaulDB.tblUsers.Eof) AND (bFound = False) do
  begin

    // =============================
    // check user exists
    // =============================
    if dbmSwifthaulDB.tblUsers['Username'] = sEnteredUsername then
    begin

      bFound := true;

      if (bFound = true) AND (dbmSwifthaulDB.tblUsers['Deleted'] = 0) then
      begin
        if Trim(dbmSwifthaulDB.tblUsers['Password']) = Trim(sEnteredPassword)
          then
        begin

          bRightPassword := true;

        end; // end of if password is correct

      end // if the user exist and the account has not been deleted
      else if (bFound = true) AND (dbmSwifthaulDB.tblUsers['Deleted'] = 1) then
      begin

        iDeleted := 1;

      end; // end of nested if statement, check if user was deleted

    end
    else
    begin

      dbmSwifthaulDB.tblUsers.Next;

    end; // check if the username entered by the user is the same as what was found in the database

  end; // end of while loop

  // ShowMessage(dbmSwifthaulDB.tblUsers['Password'] + #13 + sEnteredPassword);

  // ================================
  // if the user is not in the DB
  // ================================
  if iDeleted = 1 then
  begin

    ShowMessage('User has been deleted');

  end // end of if statement
  else if iDeleted = 0 then
  begin

    // ================================
    // if the user is not in the DB
    // ================================
    if (bFound = False) OR (bRightPassword = False) then
    begin

      ShowMessage('Invalid username or password.');

    end
    else if (bFound = true) AND (bRightPassword = true) then
    begin

      // Writeln(tRememberUser, BoolToStr(chkRememberLogin.Checked));

      // Checking if the user wants to be remembered for easy access next time
      if chkRememberLogin.Checked then
      begin

        Writeln(tRememberUser, dbmSwifthaulDB.tblUsers['Username']);
        Writeln(tRememberUser, dbmSwifthaulDB.tblUsers['Password']);

        CloseFile(tRememberUser);

      end
      else
      begin

        Writeln(tRememberUser, 'e');

        CloseFile(tRememberUser);

      end; // if the user wants their details to be remembered

      // add logged in user to the user log
      Append(tUserLog);

      Writeln(tUserLog, DateToStr(Date) + #9 + TimeToStr(Now)
          + #9 + dbmSwifthaulDB.tblUsers['UserID']
          + #9 + dbmSwifthaulDB.tblUsers['Username']
          + #9 + dbmSwifthaulDB.tblUsers['UserType']);

      CloseFile(tUserLog);

      sUserType := dbmSwifthaulDB.tblUsers['UserType'];

      if sUserType = 'Customer' then
      begin

        ShowMessage('Login successful.');
        frmProductListing.Show;

        frmProductListing.sedQuantity.MinValue := 0;
        frmProductListing.sedQuantity.MaxValue := 100;
        frmProductListing.sedQuantity.Value := 0;
        frmProductListing.lblPrice.Caption := '<Price>';
        frmProductListing.lsvCart.Clear;

        frmLogin.Hide;

      end
      else if sUserType = 'Supplier' then
      begin

        ShowMessage('Login successful.');
        frmSupplyMenu.Show;

        AssignFile(tSuppliers, 'Suppliers.txt');
        // getting supply menu ready
        Reset(tSuppliers);
        while not Eof(tSuppliers) do
        begin

        Readln(tSuppliers, sLine);
        if Copy(sLine, 1, 2) = dbmSwifthaulDB.tblUsers['UserID'] then
        begin

        Delete(sLine, 1, 3);
        sSupplierCompany := sLine;
        frmSupplyMenu.lblCompanyName.Caption := sSupplierCompany;

        end;//end of if statement
        end;//end of while loop
        CloseFile(tSuppliers);

        frmSupplyMenu.cmbMenus.ItemIndex := 0;
        frmSupplyMenu.cmbCharts.Visible := False;
        frmSupplyMenu.lblCharts.Visible := False;
        frmSupplyMenu.chtChart.Visible := False;


        frmLogin.Hide;

      end
      else if sUserType = 'Admin' then // Administrator
      begin

        ShowMessage('Welcome Admin.');
        frmAdminPanel.Show;

        // getting admin panel ready
        frmAdminPanel.pnlUsers.Visible := true;
        frmAdminPanel.pnlProducts.Visible := False;
        frmAdminPanel.pnlPackaged.Visible := False;
        frmAdminPanel.pnlCargo.Visible := False;
        frmAdminPanel.pnlVehicles.Visible := False;

        frmAdminPanel.cmbCommands.ItemIndex := -1;
        frmAdminPanel.cmbCommands.Text := 'Commands';
        frmAdminPanel.dbgQuery.Visible := False;

        frmAdminPanel.chkCustomCMDs.Checked := False;
        frmAdminPanel.pnlCustomCMDs.Visible := False;

        frmLogin.Hide;

      end; // end of navigation between user windows

    end; // end of nested if statement, if all requirement for finding user are met

  end; // end of if statement, check if account was deleted

end; // end of login

procedure TfrmLogin.edtPasswordClick(Sender: TObject);
begin
  // ==============================================================================
  // Set password edit box
  // ==============================================================================
  if edtPassword.Text = 'Password' then
  begin

    edtPassword.Text := '';
    edtPassword.PasswordChar := '*'; // sets password box to hidden
    imgPassVisability.Picture.LoadFromFile('HidePasswordIcon.jpg');

  end; // end of if

end; // end of edtPassword clicked

procedure TfrmLogin.edtPasswordExit(Sender: TObject);
begin
  // ==============================================================================
  // reset password edit box when clicked out
  // ==============================================================================
  if edtPassword.Text = '' then
  begin

    edtPassword.Text := 'Password';
    edtPassword.PasswordChar := #0; // sets password box to hidden
    imgPassVisability.Picture.LoadFromFile('ShowPasswordIcon.jpg');

  end; // end of if

end; // end of edtPassword exit

procedure TfrmLogin.imgPassVisabilityClick(Sender: TObject);
begin
  // ==============================================================================
  // Visability button
  // ==============================================================================
  if edtPassword.PasswordChar = '*' then
  begin

    edtPassword.PasswordChar := #0; // sets password box to show text
    imgPassVisability.Picture.LoadFromFile('ShowPasswordIcon.jpg');

  end // end of if
  else if (edtPassword.PasswordChar = #0) AND (edtPassword.Text <> 'Password')
    then
  begin

    edtPassword.PasswordChar := '*'; // sets password box to hidden
    imgPassVisability.Picture.LoadFromFile('HidePasswordIcon.jpg');

  end; // end of else if

end; // end of imgPassVisability

procedure TfrmLogin.lblSignUpClick(Sender: TObject);
begin
  // ==============================================================================
  // Sign Up button (Label)
  // ==============================================================================

  // Change the focus when user leaves
  btnExit.SetFocus;

  // Clear user details
  edtUsername.Text := 'Username';
  edtPassword.Text := 'Password';
  edtPassword.PasswordChar := #0; // sets password box to show text
  imgPassVisability.Picture.LoadFromFile('ShowPasswordIcon.jpg');

  // Go to Sign Up page
  frmSignUp.Show;
  frmLogin.Hide;

end; // end of lblSignUp clicked

end.
