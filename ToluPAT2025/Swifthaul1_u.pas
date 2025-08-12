unit Swifthaul1_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Spin, StdCtrls, jpeg, ExtCtrls, ShellAPI, conSwifthaulDB_u;

type
  TfrmSignUp = class(TForm)
    Button1: TButton;
    btnExit: TButton;
    btnBackToLogin: TButton;
    cmbUserType: TComboBox;
    edtUsername: TEdit;
    edtPassword: TEdit;
    edtConfirmPassword: TEdit;
    edtEmail: TEdit;
    imgPassVisability: TImage;
    Label1: TLabel;
    Label3: TLabel;
    sedAge: TSpinEdit;
    TImage: TImage;
    procedure btnBackToLoginClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure imgPassVisabilityClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtPasswordClick(Sender: TObject);
    procedure edtConfirmPasswordExit(Sender: TObject);
    procedure edtPasswordExit(Sender: TObject);
    procedure edtConfirmPasswordClick(Sender: TObject);
    procedure edtEmailClick(Sender: TObject);
    procedure edtEmailExit(Sender: TObject);
    procedure edtUsernameClick(Sender: TObject);
    procedure edtUsernameExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSignUp: TfrmSignUp;
  tSuppliers: TextFile;

implementation

// connected forms
Uses Swifthaul_u, Swifthaul2_u, Swifthaul3_u, Swifthaul4_u;
{$R *.dfm}

procedure TfrmSignUp.btnExitClick(Sender: TObject);
begin
  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;

end;

procedure TfrmSignUp.Button1Click(Sender: TObject);

var
  bCapital, bNumber, bSpecialChar, bPasswordLength, bValidPassword: boolean;
  iEnteredAge: integer;
  sUserID, sEnteredUserType, sEnteredUsername, sEnteredEmail, sEnteredPassword,
    sConfirmPassword, sSupplierName: string;
  bUsernameExists, bEmailAlreadyUsed: boolean;

  tEmail: TextFile;
  sFilePath, sPythonPath, sScriptPath: string;
  sVerificationCode, sConfirmVerificationCode: string;
  bCancelVerificationProcess, bCorrectVerificationCode: boolean;
  I: integer;

begin
  // ==============================================================================
  // Sign up button
  // ==============================================================================

  bUsernameExists := False;
  bEmailAlreadyUsed := False;

  sUserID := 'U' + IntToStr(dbmSwifthaulDB.tblUsers.RecordCount + 1);
  sEnteredUserType := cmbUserType.Items[cmbUserType.ItemIndex];
  iEnteredAge := sedAge.Value;
  sEnteredUsername := edtUsername.Text;
  sEnteredEmail := Trim(edtEmail.Text);
  sEnteredPassword := edtPassword.Text;
  sConfirmPassword := edtConfirmPassword.Text;

  bCapital := False;
  bNumber := False;
  bSpecialChar := False;
  bPasswordLength := False;
  bValidPassword := False;

  bCancelVerificationProcess := False;
  bCorrectVerificationCode := False;

  AssignFile(tSuppliers, 'Suppliers.txt');
  // Rewrite(tSuppliers);

  // ========================================
  // check if details already exists in DB
  // ========================================
  dbmSwifthaulDB.tblUsers.First;
  while not dbmSwifthaulDB.tblUsers.Eof do
  begin

    if sEnteredUsername = dbmSwifthaulDB.tblUsers['Username'] then
    begin

      bUsernameExists := True;

    end; // if the username is already used and is in the DB

    if sEnteredEmail = dbmSwifthaulDB.tblUsers['Email'] then
    begin

      bEmailAlreadyUsed := True;

    end; // if the email used is already used and is in the DB

    dbmSwifthaulDB.tblUsers.Next;
  end; // end of while loop

  if (iEnteredAge < 18) OR (iEnteredAge > 100) then
  begin

    ShowMessage('The age you have entered is not a valid age.');
    Application.Terminate;

  end // end of if the age entered is not valid
  else
  begin

    if (sEnteredUserType = 'User Type') OR (sEnteredUsername = 'Username') OR
      (sEnteredEmail = 'Email') OR (sEnteredPassword = 'Password') then
    begin

      ShowMessage('Please fill in all the input boxes.');

    end // end of if not all the input boxes where filled
    else
    begin

      if (Pos('@', sEnteredEmail) <= 1) or (Pos('.', sEnteredEmail) <= Pos('@',
          sEnteredEmail) + 1) then // @ is present and is not the first character, and . is present and after @
      begin

        ShowMessage(
          'Please enter a valid email address. Example: johnD@example.com');

      end // end of if the email entered is not valid
      else
      begin

        // =========================================
        // Password validation
        // =========================================

        if Length(sEnteredPassword) < 8 then
        begin

          // ShowMessage('Your password must be at least 8 digits long.');

        end
        else
        begin

          bPasswordLength := True;

          for I := 1 to Length(sEnteredPassword) do
          begin

            // Capital check
            if bCapital = False then
            begin

              if sEnteredPassword[I] IN ['A' .. 'Z'] then
              begin

                bCapital := True;

              end; // if there are capitals in the string

            end; // end of if the user's password contains capitals

            // Number check
            if bNumber = False then
            begin

              if sEnteredPassword[I] IN ['0' .. '9'] then
              begin

                bNumber := True;

              end; // if there are numbers in the string

            end; // end of if the user's password contains numbers

            // Special character check
            if bSpecialChar = False then
            begin

              if sEnteredPassword[I] IN ['!', '@', '#', '$', '%', '_'] then
              begin

                bSpecialChar := True;

              end; // if there are numbers in the string

            end; // end of if the user's password contains numbers

          end; // end of for loop

        end; // end of if the length of the password is valid

        if (bPasswordLength = True) AND (bCapital = True) AND (bNumber = True)
          AND (bSpecialChar = True) then
        begin

          bValidPassword := True;

        end; // end of checking if the password is valid

        if bValidPassword = False then
        begin

          ShowMessage(BoolToStr(bPasswordLength));
          ShowMessage(BoolToStr(bCapital));
          ShowMessage(BoolToStr(bNumber));
          ShowMessage(BoolToStr(bSpecialChar));

          ShowMessage(
            'The password you have entered does not meet the password requirements.' + #13 +
              #13 + 'Password must be at least 8 digits long.' + #13 +
              '-Password must contain at least 1 capital letter.' + #13 +
              '-Password must contain at least 1 number.' + #13 +
              '-Password must contain at least 1 special character (!, @, #, $, %, _).');

        end // if the entered password is not valid
        else
        begin

          if edtConfirmPassword.Text = 'Confirm Password' then
          begin

            ShowMessage('Please confirm your password.');

          end // end of if the confirmation for the password was not filled in
          else
          begin
            if (bUsernameExists = True) then
            begin

              ShowMessage
                ('The username you have entered is already being used.');
              edtUsername.Text := 'Username';

            end // end of if the username already exists
            else if (bEmailAlreadyUsed = True) then
            begin

              ShowMessage(
                'The email you are trying to use is already being used.');
              edtEmail.Text := 'Email';

            end // end of if the email already exists
            else
            begin

              if Trim(sConfirmPassword) <> Trim(sEnteredPassword) then
              begin

                ShowMessage('Passwords do not match.');
                edtConfirmPassword.PasswordChar := #0;
                edtConfirmPassword.Text := 'Confirm Password';

              end // end of if the password entered and confirmation password are not the same
              else if sConfirmPassword = sEnteredPassword then
              begin

                // ========================================================
                // Email Code
                // ========================================================

                // setting up text file
                AssignFile(tEmail, 'Email.txt');
                Rewrite(tEmail);

                // Path setups
                sPythonPath := 'python.exe';
                sScriptPath := 'email_sender.py';
                sFilePath := 'Email.txt';

                // Verification code
                sVerificationCode := IntToStr(100000 + Random(900000));

                // Email content
                Writeln(tEmail, 'sender_email=toluwanimiomoyeni30@gmail.com');
                Writeln(tEmail, 'sender_password=ryoe qizb fvlq zsub');
                Writeln(tEmail, 'recipient_email=' + sEnteredEmail);
                Writeln(tEmail,
                  'subject=Action Required: One-Time Verification Code.');
                Writeln(tEmail, 'body=Hi ' + sEnteredUsername + #13 + #13 +
                    'You''re receiving this email because a request was made for a one-time code that can be used for verification.' +
                    #13 +
                    #13
                    +
                    'Please enter the following code for account verification: '
                    + sVerificationCode + #13 + #13 + 'Sincerely,' + #13 +
                    'SwiftHaul');

                // Details to be put in text file
                CloseFile(tEmail);

                // calling python script
                ShellExecute(0, 'open', PChar(sPythonPath), PChar(sScriptPath),
                  nil, SW_SHOWNORMAL);

                // ===============================
                // Filling account details
                // ===============================
                sConfirmVerificationCode := InputBox('Verification',
                  'Enter the code that was sent to your email' + #13 +
                    'Type "Cancel" to end the process early' + #13 +
                    'Press the sign up button again to send a new code.', '');

                while (bCorrectVerificationCode = False) AND
                  (bCancelVerificationProcess = False) do
                begin

                  if sConfirmVerificationCode = 'Cancel' then
                  begin

                    bCancelVerificationProcess := True;

                  end // if the process was cancelled
                  else
                  begin

                    if sConfirmVerificationCode = sVerificationCode then
                    begin

                      // ==========================================
                      // Adding user to DB
                      // ==========================================
                      bCorrectVerificationCode := True;

                      if sEnteredUserType = 'Supplier' then
                      begin
                        // for new suppliers being added
                        /// ///////////////////////////////////////////////////////
                        sSupplierName := InputBox('Supplier Name',
                          'Enter the name of your company: ', '');

                        if sSupplierName = '' then
                        begin

                          sSupplierName := InputBox('Supplier Name',
                            'No company name was entered, please try again:',
                            '');

                        end;

                        Append(tSuppliers);
                        Writeln(tSuppliers, sUserID + '#' + sSupplierName);
                        // line giving error
                        CloseFile(tSuppliers);

                        dbmSwifthaulDB.tblUsers.Insert;

                        dbmSwifthaulDB.tblUsers['UserID'] := sUserID;
                        dbmSwifthaulDB.tblUsers['Username'] := sEnteredUsername;
                        dbmSwifthaulDB.tblUsers['Age'] := iEnteredAge;
                        dbmSwifthaulDB.tblUsers['UserType'] := sEnteredUserType;
                        dbmSwifthaulDB.tblUsers['Password'] := sEnteredPassword;
                        dbmSwifthaulDB.tblUsers['Email'] := sEnteredEmail;
                        dbmSwifthaulDB.tblUsers['DateJoined'] := DateToStr
                          (Date);
                        dbmSwifthaulDB.tblUsers['Deleted'] := 0;

                        dbmSwifthaulDB.tblUsers.Post;

                        ShowMessage(sEnteredUserType + ' successfully added.');

                      end
                      else
                      begin
                        // all other users being added

                        dbmSwifthaulDB.tblUsers.Insert;

                        dbmSwifthaulDB.tblUsers['UserID'] := sUserID;
                        dbmSwifthaulDB.tblUsers['Username'] := sEnteredUsername;
                        dbmSwifthaulDB.tblUsers['Age'] := iEnteredAge;
                        dbmSwifthaulDB.tblUsers['UserType'] := sEnteredUserType;
                        dbmSwifthaulDB.tblUsers['Password'] := sEnteredPassword;
                        dbmSwifthaulDB.tblUsers['Email'] := sEnteredEmail;
                        dbmSwifthaulDB.tblUsers['DateJoined'] := DateToStr
                          (Date);
                        dbmSwifthaulDB.tblUsers['Deleted'] := 0;

                        dbmSwifthaulDB.tblUsers.Post;

                        ShowMessage(sEnteredUserType + ' successfully added.');

                      end;

                      // Clear user details
                      sedAge.Value := 0;
                      cmbUserType.ItemIndex := -1;
                      cmbUserType.Text := 'User Type';
                      edtUsername.Text := 'Username';
                      edtEmail.Text := 'Email';
                      edtPassword.Text := 'Password';
                      edtPassword.PasswordChar := #0;
                      // sets password box to show text
                      imgPassVisability.Picture.LoadFromFile
                        ('ShowPasswordIcon.jpg');
                      edtConfirmPassword.Text := 'Confirm Password';
                      edtConfirmPassword.PasswordChar := #0;
                      // sets password box to show text

                      // Go to Sign Up page
                      frmLogin.Show;
                      frmSignUp.Close;

                    end // end of if the verification code is correct
                    else
                    begin

                      ShowMessage('Incorrect verification code');
                      sConfirmVerificationCode := InputBox('Verification',
                        'Enter the code that was sent to your email' + #13 +
                          'Type "Cancel" to end the process early' + #13 +
                          'Press the sign up button again to send a new code.',
                        '');

                    end; // end of if the verification code is incorrect

                  end; // if the process was not yet cancelled

                end; // end of while verification and cancelled are not true

              end; // end of if the password entered and confirmation password are the same

            end; // end of if the password confirmation box was filled

          end; // end of if the password entered is valid

        end; // end of if the email entered by the user is valid

      end; // end of if the users details where not found in the database

    end; // end of if any of the user fields are missing

  end; // end of if the user's age does not meet the age requirements

end;

// end of btnExit clicked

procedure TfrmSignUp.edtEmailClick(Sender: TObject);
begin
  // ==============================================================================
  // Set Email edit box
  // ==============================================================================
  if edtEmail.Text = 'Email' then
  begin

    edtEmail.Text := '';

  end; // end of if

end; // end of edtEmail exit

procedure TfrmSignUp.edtEmailExit(Sender: TObject);
begin
  // ==============================================================================
  // reset Email edit box when clicked out
  // ==============================================================================

  if edtEmail.Text = '' then
  begin

    edtEmail.Text := 'Email';

  end; // end of if
end; // end of edtEmail exit

// end of btnExit clicked

procedure TfrmSignUp.btnBackToLoginClick(Sender: TObject);
begin
  // ==============================================================================
  // Back to Login Button
  // ==============================================================================

  // Change the focus when user leaves
  btnExit.SetFocus;

  // Clear user details
  sedAge.Value := 0;
  cmbUserType.ItemIndex := -1;
  cmbUserType.Text := 'User Type';
  edtUsername.Text := 'Username';
  edtEmail.Text := 'Email';
  edtPassword.Text := 'Password';
  edtPassword.PasswordChar := #0; // sets password box to show text
  imgPassVisability.Picture.LoadFromFile('ShowPasswordIcon.jpg');
  edtConfirmPassword.Text := 'Confirm Password';
  edtConfirmPassword.PasswordChar := #0; // sets password box to show text

  // Go to Sign Up page
  frmLogin.Show;

  // Change the focus when user leaves
  frmLogin.btnExit.SetFocus;

  // Clear user details
  frmLogin.edtUsername.Text := 'Username';
  frmLogin.edtPassword.Text := 'Password';
  frmLogin.edtPassword.PasswordChar := #0; // sets password box to show text
  frmLogin.imgPassVisability.Picture.LoadFromFile('ShowPasswordIcon.jpg');

  frmSignUp.Close;

end; // end of btnBackToLogin clicked

procedure TfrmSignUp.edtConfirmPasswordClick(Sender: TObject);
begin
  // ==============================================================================
  // Set confirm password edit box
  // ==============================================================================
  if edtConfirmPassword.Text = 'Confirm Password' then
  begin

    edtConfirmPassword.Text := '';
    edtConfirmPassword.PasswordChar := '*';
    // sets confirm password box to hidden

  end; // end of if

end; // end of confirm password click

procedure TfrmSignUp.edtConfirmPasswordExit(Sender: TObject);
begin
  // ==============================================================================
  // reset confirm password edit box when clicked out
  // ==============================================================================

  if edtConfirmPassword.Text = '' then
  begin

    edtConfirmPassword.Text := 'Confirm Password';
    edtConfirmPassword.PasswordChar := #0; // sets password box to hidden

  end; // end of if

end; // end of confirm password exit

procedure TfrmSignUp.edtPasswordClick(Sender: TObject);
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

procedure TfrmSignUp.edtPasswordExit(Sender: TObject);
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

end;

procedure TfrmSignUp.edtUsernameClick(Sender: TObject);
begin
  // ==============================================================================
  // Set Username edit box
  // ==============================================================================
  if edtUsername.Text = 'Username' then
  begin

    edtUsername.Text := '';

  end; // end of if

end; // end of edtUsername clicked

procedure TfrmSignUp.edtUsernameExit(Sender: TObject);
begin
  // ==============================================================================
  // reset Username edit box when clicked out
  // ==============================================================================

  if edtUsername.Text = '' then
  begin

    edtUsername.Text := 'Username';

  end; // end of if

end; // end of edtUsername exit

// end of edit password exit

procedure TfrmSignUp.FormCreate(Sender: TObject);
begin
  // ==============================================================================
  //
  // ==============================================================================

  // filling combo box for user types
  cmbUserType.Items.Add('Customer');
  cmbUserType.Items.Add('Supplier');
  cmbUserType.Items.Add('Admin');

end; // Form create

procedure TfrmSignUp.imgPassVisabilityClick(Sender: TObject);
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

end; // Hide/show password

end.
