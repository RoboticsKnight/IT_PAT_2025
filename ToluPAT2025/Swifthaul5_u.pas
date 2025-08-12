unit Swifthaul5_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, jpeg, DateUtils, ExtCtrls, clsLogin, clsProduct, clsVehicle, conSwifthaulDB_u;

type
  TfrmCheckout = class(TForm)
    tImage: TImage;
    lsvCart: TListView;
    Label5: TLabel;
    btnLogOut: TButton;
    Button2: TButton;
    btnBack: TButton;
    cmbFinallLocation: TComboBox;
    lblLocation: TLabel;
    btnSwitch: TButton;
    edtInitialLocation: TEdit;
    edtInitialLocationB: TEdit;
    edtCardNum: TEdit;
    edtExpMonth: TEdit;
    edtExpYear: TEdit;
    edtCVV: TEdit;
    btnPay: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure btnBackClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnLogOutClick(Sender: TObject);
    procedure cmbFinallLocationChange(Sender: TObject);
    procedure btnSwitchClick(Sender: TObject);
    procedure edtCVVClick(Sender: TObject);
    procedure edtCVVExit(Sender: TObject);
    procedure edtCardNumClick(Sender: TObject);
    procedure edtCardNumExit(Sender: TObject);
    procedure edtExpMonthExit(Sender: TObject);
    procedure edtExpMonthClick(Sender: TObject);
    procedure edtExpYearClick(Sender: TObject);
    procedure edtExpYearExit(Sender: TObject);
    procedure btnPayClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  //arrCars : array of string;

  frmCheckout: TfrmCheckout;
  objLogin : TLogin;
  dDistance, dTotalCost : double;
  sInitialLocation : string;
  objProduct : TProduct;
  objVehicle : TVehicle;


implementation

uses Swifthaul_u, Swifthaul2_u, Swifthaul6_u;

{$R *.dfm}

procedure TfrmCheckout.btnBackClick(Sender: TObject);
begin

frmProductListing.Show;
frmCheckout.Hide;

end;

procedure TfrmCheckout.btnPayClick(Sender: TObject);

var
sCardNum : string;
iSum, iCalc, iNum1, iNum2 : integer;
bValidCard, bValidCVV : boolean;
  I: Integer;

iQuantity, iIDNum, iCount, iVehicleIndex : integer;
dCargoLength, dCargoWidth, dCargoHeight, dSurfaceArea : double;
sItem, sVehicle, sCurrentVehicle, sSelectedVehicle : string;
arrVehicles : array of string;

sID : string;
iNum : integer;

begin
  // ==============================================================================
  // Payment button
  // ==============================================================================

  sCardNum := edtCardNum.Text;

  bValidCard := False;
  bValidCVV := False;

  iIDNum := 0;
  iCount := 0;

  //SetLength(arrVehicles, 0);


  dbmSwifthaulDB.tblVehicles.First;
  while not dbmSwifthaulDB.tblVehicles.Eof do
  begin

  if dbmSwifthaulDB.tblVehicles['Deleted'] = False then
  begin

  objVehicle := TVehicle.Create(dbmSwifthaulDB.tblVehicles['VehicleID'], dbmSwifthaulDB.tblVehicles['LicensePlate'], dbmSwifthaulDB.tblVehicles['Category'], dbmSwifthaulDB.tblVehicles['InitialLocation'], dbmSwifthaulDB.tblVehicles['FinalLocation'], dbmSwifthaulDB.tblVehicles['VehicleAverageSpeed'], dbmSwifthaulDB.tblVehicles['AvailableSpace'], dbmSwifthaulDB.tblVehicles['FuelAmount'], dbmSwifthaulDB.tblVehicles['FuelConsumption'], dbmSwifthaulDB.tblVehicles['Deleted']);

  end;//end of checking if the current vehicle is deleted


if (edtInitialLocationB.Visible = False)and (lblLocation.Caption = '---------->') and (Trim(objVehicle.getInitialLocation) = Trim(edtInitialLocation.Text)) and (Trim(objVehicle.getFinalLocation) = Trim(cmbFinallLocation.Text)) then
  begin

  Inc(iCount);
  SetLength(arrVehicles, iCount + 1);
  arrVehicles[iCount] := objVehicle.getVehicleID;

  ShowMessage('Car');

  end
  else if (edtInitialLocationB.Visible = False) AND (lblLocation.Caption = '<----------') AND (objVehicle.getInitialLocation = cmbFinallLocation.Text) AND (objVehicle.getFinalLocation = edtInitialLocation.Text) then
  begin

  Inc(iCount);
  SetLength(arrVehicles, iCount);
  arrVehicles[iCount - 1] := objVehicle.getVehicleID;

  ShowMessage('Reverse Car');

  end
  else if (edtInitialLocationB.Visible = True) AND (lblLocation.Caption = '---------->') AND (objVehicle.getInitialLocation = edtInitialLocationB.Text) AND (objVehicle.getFinalLocation = cmbFinallLocation.Text) then
  begin

  //Inc(iCount);
  SetLength(arrVehicles, Length(arrVehicles) + 1 {iCount} );
  arrVehicles[High(arrVehicles)] := objVehicle.getVehicleID;
  //arrVehicles[iCount - 1] := objVehicle.getVehicleID;

  ShowMessage('Boat');

  end;//end of if statement


  dbmSwifthaulDB.tblVehicles.Next;
  end;//end of while loop

  if Length(arrVehicles) = 1 then
  begin

  ShowMessage(arrVehicles[0]);
  sVehicle := arrVehicles[0];

  end
  else
  begin

  while sVehicle = '' do
  begin

  sVehicle := arrVehicles[Random(Length(arrVehicles))];

  end;

  end;//end of choosing vehicle  //=======================================================

  // checking the users card

  if (sCardNum = '################') OR (edtCVV.Text = '000') OR (edtExpMonth.Text = '00') OR (edtExpYear.Text = '00') then
  begin

  ShowMessage('Please fill in the necissery.');

  end
  else
  begin


  for I := 1 to  Length(sCardNum) do
  begin

  if not StrToInt(sCardNum[I]) in [0..9] then
  begin

  ShowMessage('Invalid card number.');

  end
  else
  begin

  if Odd(I) then
  begin

  //showmessage(sCardNum[I]);

  iCalc := StrToInt(sCardNum[I]) * 2;

  if iCalc >= 10 then
  begin

  iNum1 := StrToInt(Copy(IntToStr(iCalc), 1, 1));
  iNum2 := StrToInt(Copy(IntToStr(iCalc), 2, 1));

  iCalc := iNum1 + iNum2;

  end;//end of nested if statement

  end//end of if statement
  else
  begin

  iCalc := StrToInt(sCardNum[I]);

  end;//end of if the number is even

  iSum := iSum + iCalc;

  end;

  end;//end of for loop


  //===========================
  if iSum MOD 10 = 0 then
  begin

  if (Length(edtCVV.Text) <> 3) OR (Length(edtExpMonth.Text) <> 2) OR (Length(edtExpYear.Text) <> 2) then
  begin

  ShowMessage('Please fill in the fields properly.');

  end
  else
  begin

  if StrToInt(edtExpMonth.Text) in [1..12] then
  begin


if (StrToInt(edtExpYear.Text) > YearOf(Date) MOD 100) OR ((StrToInt(edtExpYear.Text) = YearOf(Date) MOD 100) AND (StrToInt(edtExpMonth.Text) >= MonthOf(Date))) then
  begin

  bValidCVV := True;
  for I := 1 to Length(edtCVV.Text) do
  begin

  if not (edtCVV.Text[I] in ['0'..'9']) then
  begin

  bValidCVV := False;

  end;//end of if statement

  end;//end of for loop

  if bValidCVV = True then
  begin

  bValidCard := True;

  end;//end of checking the CVV


  end//if the month and year are valid
  else
  begin

  ShowMessage('This card has expired.');

  end;//if the month and/or year invalid


  end//end of luhn algorithm check
  else
  begin

  ShowMessage('Invalid expiration date.');

  end;//end of if the month falls out of range

  end;// if the field length requirement is not met

  end
  else
  begin

  ShowMessage('Invalid card number');

  end;


  end;//end of checking if the fields are filled


  //==================================
  //when the payment is successful
  //==================================

  if bValidCard = True then
  begin

  ShowMessage('Payment successfully authorised');
  ShowMessage('Thank you for choosing us');

  //=====================
  //sorting cargo
  //=====================

  //dbmSwifthaulDB.tblPackaged.Insert;

    iIDNum := 0;
  dbmSwifthaulDB.tblCargo.First;
  while not dbmSwifthaulDB.tblCargo.Eof do
  begin
    sID := dbmSwifthaulDB.tblCargo['CargoID'];
    if Length(sID) > 1 then
    begin
      iNum := StrToIntDef(Copy(sID, 2, MaxInt), 0);
      if iNum > iIDNum then
      begin
        iIDNum := iNum;
      end;
    end;
    dbmSwifthaulDB.tblCargo.Next;
  end;

    //iIDNum := dbmSwifthaulDB.tblCargo.RecordCount + 1;
  dbmSwifthaulDB.tblCargo.Insert;//=================================================

  dbmSwifthaulDB.tblCargo['CargoID'] := 'C' + IntToStr(iIDNum + 1);
  dbmSwifthaulDB.tblCargo['UserID'] := objLogin.getUserID;
  //dbmSwifthaulDB.tblCargo['VehicleID'] := 'V0';
  dbmSwifthaulDB.tblCargo['DeliveryStatus'] := 'Processing';
  {dbmSwifthaulDB.tblCargo['Length'] := 0;
  dbmSwifthaulDB.tblCargo['Width'] := 0;
  dbmSwifthaulDB.tblCargo['Height'] := 0; }
  dCargoLength := 0;
  dCargoWidth := 0;
  dCargoHeight := 0;


  dbmSwifthaulDB.tblCargo.Post;

  ShowMessage(sVehicle);

  for I := 0 to lsvCart.Items.Count - 4 do
  begin

  sItem := lsvCart.Items[I].Caption;
  iQuantity := StrToInt(lsvCart.Items[I].SubItems[0]);
  //ShowMessage(sItem + #13 + IntToStr(iQuantity));


  dbmSwifthaulDB.tblProducts.First;
  while not dbmSwifthaulDB.tblProducts.Eof do
  begin

    objProduct := TProduct.Create(dbmSwifthaulDB.tblProducts['ProductID'],
    dbmSwifthaulDB.tblProducts['UserID'], dbmSwifthaulDB.tblProducts['Product'],
    dbmSwifthaulDB.tblProducts['Length'], dbmSwifthaulDB.tblProducts['Width'],
    dbmSwifthaulDB.tblProducts['Height'], dbmSwifthaulDB.tblProducts['Price'],
    dbmSwifthaulDB.tblProducts['NumberOfSales'],
    dbmSwifthaulDB.tblProducts['Deleted']);


    if objProduct.getProduct = sItem then
    begin

    objProduct.updateNumSales(iQuantity);

    //updating number of sales
    dbmSwifthaulDB.tblProducts.Edit;
    dbmSwifthaulDB.tblProducts['NumberOfSales'] := objProduct.getNumSales;
    dbmSwifthaulDB.tblProducts.Post;

    dbmSwifthaulDB.tblPackaged.Insert;

    dbmSwifthaulDB.tblPackaged['ProductID'] := objProduct.getProductID;
    dbmSwifthaulDB.tblPackaged['CargoID'] := 'C' + IntToStr(iIDNum);
    dbmSwifthaulDB.tblPackaged['Quantity'] := iQuantity;
    dbmSwifthaulDB.tblPackaged['DateLoaded'] := IncDay(Date, 2);

    dbmSwifthaulDB.tblPackaged.Post;


    dbmSwifthaulDB.tblCargo.Edit;

    dCargoLength := dCargoLength + (objProduct.getLength * iQuantity);
    dCargoWidth := dCargoWidth + (objProduct.getWidth * iQuantity);
    dCargoHeight := dCargoHeight + (objProduct.getHeight * iQuantity);

     {
    dbmSwifthaulDB.tblCargo['Length'] := dbmSwifthaulDB.tblCargo['Length'] + objProduct.getLength;
    dbmSwifthaulDB.tblCargo['Width'] := dbmSwifthaulDB.tblCargo['Width'] + objProduct.getWidth;
    dbmSwifthaulDB.tblCargo['Height'] := dbmSwifthaulDB.tblCargo['Height'] + objProduct.getHeight;
    }

    dbmSwifthaulDB.tblCargo.Post;

    end;//end of if statement

  dbmSwifthaulDB.tblProducts.Next;
  end;//end of while loop

  end;//end of for loop

    ShowMessage(sVehicle);

  dbmSwifthaulDB.tblCargo.Edit;

  dbmSwifthaulDB.tblCargo['Length'] := dCargoLength;
  dbmSwifthaulDB.tblCargo['Width'] := dCargoWidth;
  dbmSwifthaulDB.tblCargo['Height'] := dCargoHeight;
  dbmSwifthaulDB.tblCargo['DateOfShipment'] := IncDay(Date, 5);

  dbmSwifthaulDB.tblCargo.Post;//===============================================

  dSurfaceArea := 2 * ((dCargoLength * dCargoWidth) + (dCargoLength * dCargoHeight) + (dCargoWidth * dCargoHeight));

  if dSurfaceArea <= objVehicle.getAvailableSpace then
  begin

  objVehicle.updateAvailableSpace(dSurfaceArea);

  dbmSwifthaulDB.tblCargo.Edit;

  dbmSwifthaulDB.tblCargo['VehicleID'] := sVehicle;

  dbmSwifthaulDB.tblCargo.Post;

  end
  else
  begin

  if Length(arrVehicles) = 1 then
  begin

  dbmSwifthaulDB.tblCargo.Edit;

  dbmSwifthaulDB.tblCargo['VehicleID'] := arrVehicles[0];
  dbmSwifthaulDB.tblCargo['DateOfShipment'] := IncDay(Date, 21);

  dbmSwifthaulDB.tblCargo.Post;

  end
  else
  begin

  //sCurrentVehicle := sVehicle;
  //sVehicle := sVehicle;

  for I := Length(arrVehicles) downto 1 do
  begin

  repeat

  iVehicleIndex := Random(Length(arrVehicles));
  sSelectedVehicle := arrVehicles[iVehicleIndex];

  until sSelectedVehicle <> sVehicle;//end of repeat

  dbmSwifthaulDB.tblCargo.Edit;

  dbmSwifthaulDB.tblCargo['VehicleID'] := sSelectedVehicle;
  dbmSwifthaulDB.tblCargo['DateOfShipment'] := IncDay(Date, 14);

  dbmSwifthaulDB.tblCargo.Post;

  end;//end of for loop

  end;


  end;

  ShowMessage(FloatToStr(dCargoLength) + #13 + FloatToStr(dCargoWidth) + #13 + FloatToStr(dCargoHeight));





  //========================================
  //To the cargo form
  //========================================
  frmCargoPg.Show;

  //reseting products page
  frmProductListing.Show;

          frmProductListing.sedQuantity.MinValue := 0;
        frmProductListing.sedQuantity.MaxValue := 100;
        frmProductListing.sedQuantity.Value := 0;
        frmProductListing.lblPrice.Caption := '<Price>';
        frmProductListing.lsvCart.Clear;

  frmProductListing.Hide;


  //reseting checkout page
  lsvCart.Clear;

  edtCardNum.Font.Color := clGray;
  edtCardNum.Text := '################';

  edtCVV.Font.Color := clGray;
  edtCVV.Text := '000';

  edtExpMonth.Font.Color := clGray;
  edtExpMonth.Text := '00';

  edtExpYear.Font.Color := clGray;
  edtExpYear.Text := '00';

  frmCheckout.Hide;

  end;//end of checking if the card was valid


  SetLength(arrVehicles, 0);

end;

procedure TfrmCheckout.btnSwitchClick(Sender: TObject);
begin

if lblLocation.Caption = '---------->' then
begin

lblLocation.Caption := '<----------';

edtInitialLocation.Text := 'Umhlanga (Durban)';
cmbFinallLocation.Items[2] := '';


end
else
begin

lblLocation.Caption := '---------->';

edtInitialLocation.Text := 'South Durban Basin (Durban)';
cmbFinallLocation.Items[2] := 'Umhlanga (Durban)';

end;


end;

procedure TfrmCheckout.Button2Click(Sender: TObject);
begin

  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;


end;

procedure TfrmCheckout.btnLogOutClick(Sender: TObject);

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

    frmCheckout.Hide;

  end; // ask user if they would like to log out of their account


end;

procedure TfrmCheckout.cmbFinallLocationChange(Sender: TObject);

var
dTransportCost : double;
rPackageCost : real;
sItemCost, sLocation : string;
  I : integer;

lstItem : TListItem;

begin

case cmbFinallLocation.ItemIndex of

0:
begin

if (cmbFinallLocation.Text = 'Papachinos Stoneridge (Gauteng)') AND (lblLocation.Caption = '---------->') then
begin

dDistance := 575;
rPackageCost := 0;

  edtInitialLocation.Text := 'South Durban Basin (Durban)';

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

sItemCost := frmProductListing.lsvCart.Items[I].SubItems[1];
sItemCost := StringReplace(sItemCost, 'R', '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, #160, '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, ' ', '', [rfReplaceAll]);

rPackageCost := rPackageCost + StrToFloat(sItemCost);

end;

dTransportCost := rPackageCost * (10/100);

frmCheckout.lsvCart.Items.Clear;
//frmCheckout.lsvCart.Items := frmProductListing.lsvCart.Items;

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

lstItem := lsvCart.Items.Add;
lstItem.Caption := frmProductListing.lsvCart.Items[I].Caption;
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[0]);
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[1]);

end;// end of for loop for copying items from the other list view


lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Transportation fees';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTransportCost, ffCurrency, 8, 2));

lsvCart.Items.Add.Caption := '';

dTotalCost := rPackageCost + dTransportCost;
lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Total cost';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTotalCost, ffCurrency, 8, 2));//price

end;

end;//Gauteng

1:
begin

if (cmbFinallLocation.Text = 'V&A Waterfront(Cape Town)') AND (lblLocation.Caption = '---------->') then
begin

dDistance := 1594;
rPackageCost := 0;

  edtInitialLocation.Text := 'South Durban Basin (Durban)';

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

sItemCost := frmProductListing.lsvCart.Items[I].SubItems[1];
sItemCost := StringReplace(sItemCost, 'R', '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, #160, '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, ' ', '', [rfReplaceAll]);

rPackageCost := rPackageCost + StrToFloat(sItemCost);

end;

dTransportCost := rPackageCost * (10/100);

frmCheckout.lsvCart.Items.Clear;
//frmCheckout.lsvCart.Items := frmProductListing.lsvCart.Items;

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

lstItem := lsvCart.Items.Add;
lstItem.Caption := frmProductListing.lsvCart.Items[I].Caption;
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[0]);
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[1]);

end;// end of for loop for copying items from the other list view


lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Transportation fees';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTransportCost, ffCurrency, 8, 2));

lsvCart.Items.Add.Caption := '';

dTotalCost := rPackageCost + dTransportCost;
lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Total cost';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTotalCost, ffCurrency, 8, 2));//price

end;

end;//Cape Town

2:
begin

if cmbFinallLocation.Text = 'Umhlanga (Durban)' then
begin

dDistance := 29.5;
rPackageCost := 0;

  edtInitialLocation.Text := 'South Durban Basin (Durban)';

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

sItemCost := frmProductListing.lsvCart.Items[I].SubItems[1];
sItemCost := StringReplace(sItemCost, 'R', '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, #160, '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, ' ', '', [rfReplaceAll]);

rPackageCost := rPackageCost + StrToFloat(sItemCost);

end;

dTransportCost := rPackageCost * (10/100);

frmCheckout.lsvCart.Items.Clear;
//frmCheckout.lsvCart.Items := frmProductListing.lsvCart.Items;

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

lstItem := lsvCart.Items.Add;
lstItem.Caption := frmProductListing.lsvCart.Items[I].Caption;
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[0]);
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[1]);

end;// end of for loop for copying items from the other list view


lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Transportation fees';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTransportCost, ffCurrency, 8, 2));

lsvCart.Items.Add.Caption := '';

dTotalCost := rPackageCost + dTransportCost;
lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Total cost';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTotalCost, ffCurrency, 8, 2));//price

end;

end;//Durban

end;

end;

procedure TfrmCheckout.edtCardNumClick(Sender: TObject);
begin

  // ==============================================================================
  // Set card number edit box
  // ==============================================================================
  if edtCardNum.Text = '################' then
  begin

  edtCardNum.Font.Color := clBlack;
    edtCardNum.Text := '';

  end; // end of if

end;

procedure TfrmCheckout.edtCardNumExit(Sender: TObject);
begin

  // ==============================================================================
  // reset card number edit box when clicked out
  // ==============================================================================
  if edtCardNum.Text = '' then
  begin

    edtCardNum.Font.Color := clGray;
    edtCardNum.Text := '################';

  end; // end of if

end;

procedure TfrmCheckout.edtCVVClick(Sender: TObject);
begin
  // ==============================================================================
  // Set CVV edit box
  // ==============================================================================
  if edtCVV.Text = '000' then
  begin

  edtCVV.Font.Color := clBlack;
    edtCVV.Text := '';

  end; // end of if

end;


procedure TfrmCheckout.edtCVVExit(Sender: TObject);
begin
  // ==============================================================================
  // reset CVV edit box when clicked out
  // ==============================================================================
  if edtCVV.Text = '' then
  begin

    edtCVV.Font.Color := clGray;
    edtCVV.Text := '000';

  end; // end of if
end;

procedure TfrmCheckout.edtExpMonthClick(Sender: TObject);
begin

  // ==============================================================================
  // Set expiration month edit box
  // ==============================================================================
  if edtExpMonth.Text = '00' then
  begin

  edtExpMonth.Font.Color := clBlack;
    edtExpMonth.Text := '';

  end; // end of if

end;

procedure TfrmCheckout.edtExpMonthExit(Sender: TObject);
begin

  // ==============================================================================
  // reset expiration month edit box when clicked out
  // ==============================================================================
  if edtExpMonth.Text = '' then
  begin

    edtExpMonth.Font.Color := clGray;
    edtExpMonth.Text := '00';

  end; // end of if

end;

procedure TfrmCheckout.edtExpYearClick(Sender: TObject);
begin

  // ==============================================================================
  // Set expiration year edit box
  // ==============================================================================
  if edtExpYear.Text = '00' then
  begin

  edtExpYear.Font.Color := clBlack;
    edtExpYear.Text := '';

  end; // end of if

end;

procedure TfrmCheckout.edtExpYearExit(Sender: TObject);
begin

  // ==============================================================================
  // reset expiration year edit box when clicked out
  // ==============================================================================
  if edtExpYear.Text = '' then
  begin

    edtExpYear.Font.Color := clGray;
    edtExpYear.Text := '00';

  end; // end of if

end;

// end of edtUsername clicked

procedure TfrmCheckout.FormShow(Sender: TObject);

var
dTransportCost, dItemCost : double;
sIDNum : string;
iIDNum, iNumCars, iNumBoats, iQuantityOfItems : integer;
sItemCost : string;
rPackageCost : real;
  I : integer;

lstItem : TListItem;
begin
  // ==============================================================================
  // When the form is initially shown
  // ==============================================================================

  edtCardNum.MaxLength := 16;
  edtCVV.MaxLength := 3;
  edtExpMonth.MaxLength := 2;
  edtExpYear.MaxLength := 2;

  edtCardNum.Text := '################';
  edtCVV.Text := '000';
  edtExpMonth.Text := '00';
  edtExpYear.Text := '00';

  edtCardNum.Font.Color := clGray;
  edtCVV.Font.Color := clGray;
  edtExpMonth.Font.Color := clGray;
  edtExpYear.Font.Color := clGray;



//laying out the carts colomns
  lsvCart.ViewStyle := vsReport;

  if lsvCart.Columns.Count = 0 then
  begin

  lsvCart.Columns.Add.Caption := 'Product';
  lsvCart.Columns.Add.Caption := 'Quantity';
  lsvCart.Columns.Add.Caption := 'Price';

  end;

objLogin := TLogin.Create(dbmSwifthaulDB.tblUsers['UserID'],
    dbmSwifthaulDB.tblUsers['Username'], dbmSwifthaulDB.tblUsers['Age'],
    dbmSwifthaulDB.tblUsers['UserType'], dbmSwifthaulDB.tblUsers['Password'],
    dbmSwifthaulDB.tblUsers['Email'], dbmSwifthaulDB.tblUsers['DateJoined'],
    dbmSwifthaulDB.tblUsers['Deleted']);

rPackageCost := 0;

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

sItemCost := frmProductListing.lsvCart.Items[I].SubItems[1];
sItemCost := StringReplace(sItemCost, 'R', '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, #160, '', [rfReplaceAll]);
sItemCost := StringReplace(sItemCost, ' ', '', [rfReplaceAll]);

rPackageCost := rPackageCost + StrToFloat(sItemCost);

end;

 { sIDNum := objLogin.getUserID;
  Delete(sIDNum, 1, 1);
  iIDNum := StrToInt(sIDNum);
  ShowMessage(sIDNum + #9 + IntToStr(iIDNum)); }

  iQuantityOfItems := 0;
  lblLocation.Caption := '---------->';

  for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
  begin

  iQuantityOfItems := iQuantityOfItems + StrToInt(frmProductListing.lsvCart.Items[I].SubItems[0]);

  end;

  if iQuantityOfItems <= 5 then
  begin

  dDistance := 575;

  btnSwitch.Visible := True;
  edtInitialLocation.Visible := True;
  edtInitialLocationB.Visible := False;

  cmbFinallLocation.Clear;
  cmbFinallLocation.Items.Add('Papachinos Stoneridge (Gauteng)');
  cmbFinallLocation.Items.Add('V&A Waterfront(Cape Town)');
  cmbFinallLocation.Items.Add('Umhlanga (Durban)');

  dTransportCost := rPackageCost * (10/100);//=================================================================

  end
  else
  begin

  btnSwitch.Visible := False;
  edtInitialLocation.Visible := False;
  edtInitialLocationB.Visible := True;

  if Random(2) = 0 then
  begin

  sInitialLocation := 'Port of Shanghai (China)';
  dDistance := 13337;

  end
  else
  begin

  sInitialLocation := 'New York Harbour (USA)';
    dDistance := 14430;

  end;

  cmbFinallLocation.Items.Clear;
  cmbFinallLocation.Items.Add('Port of Durban (Durban)');

  dTransportCost := rPackageCost + (rPackageCost / dDistance) + 20;

  end;


  //ShowMessage('Initial location: ' + edtInitialLocation.Text);
  {if iIDNum MOD 3 = 0 then
  begin

  dDistance := 575;

  cmbFinallLocation.Items.Add('Papachinos Stoneridge (Gauteng)');
  cmbFinallLocation.Items.Add('V&A Waterfront(Cape Town)');
  cmbFinallLocation.Items.Add('Umhlanga (Durban)');

  dTransportCost := (10/100) * rPackageCost;//=================================================================

  end//end of while not end of tblVehicles
  else
  begin

  dDistance := 13337;

  dTransportCost := rPackageCost + (rPackageCost / dDistance) + 20;

  end;}

frmCheckout.lsvCart.Items.Clear;
//frmCheckout.lsvCart.Items := frmProductListing.lsvCart.Items;

for I := 0 to frmProductListing.lsvCart.Items.Count - 1 do
begin

lstItem := lsvCart.Items.Add;
lstItem.Caption := frmProductListing.lsvCart.Items[I].Caption;
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[0]);
lstItem.SubItems.Add(frmProductListing.lsvCart.Items[I].SubItems[1]);

end;// end of for loop for copying items from the other list view


lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Transportation fees';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTransportCost, ffCurrency, 8, 2));

lsvCart.Items.Add.Caption := '';

dTotalCost := rPackageCost + dTransportCost;
lstItem := lsvCart.Items.Add;
lstItem.Caption := 'Total cost';
lstItem.SubItems.Add('');
lstItem.SubItems.Add(FloatToStrF(dTotalCost, ffCurrency, 8, 2));//price


  //arrCars[Random(iNumCars) + 1];//the car that will take the

  {objLogin := TLogin.Create(dbmSwifthaulDB.tblUsers['UserID'],
    dbmSwifthaulDB.tblUsers['Username'], dbmSwifthaulDB.tblUsers['Age'],
    dbmSwifthaulDB.tblUsers['UserType'], dbmSwifthaulDB.tblUsers['Password'],
    dbmSwifthaulDB.tblUsers['Email'], dbmSwifthaulDB.tblUsers['DateJoined'],
    dbmSwifthaulDB.tblUsers['Deleted']);

  sIDNum := objVehicle.getVehicleID;
  Delete(sIDNum, 1, 1);
  iIDNum := StrToInt(sIDNum);

  if iIDNum MOD 3 = 0 then
  begin

  dbmSwifthaulDB.tblVehicles.First;
  while not dbmSwifthaulDB.tblVehicles.Eof do
  begin

  Inc(iNumCars);

  SetLength(arrCars, iNumCars);
  arrCars[iNumCars - 1] := dbmSwifthaulDB.tblVehicles['VehicleID'];

  dbmSwifthaulDB.tblVehicles.Next;
  end;//end of while not end of tblVehicles

  arrCars[Random(iNumCars) + 1];//the car that will take the

  if {the truck's available space > cargo size then


  end//end of if the users package will be taken by a car
  else
  begin



  end;//end of if the users package will be taken by a boat}

edtInitialLocation.Text := '';
edtInitialLocation.Text := sInitialLocation;
edtInitialLocationB.Text := sInitialLocation;

//=======================================
//setting up the size of the list view
//=======================================

lsvCart.Columns[0].Width := 150;
lsvCart.Columns[1].Width := 60;
lsvCart.Columns[2].Width := 100;

end;

end.
