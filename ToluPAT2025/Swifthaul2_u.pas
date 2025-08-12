unit Swifthaul2_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls, StdCtrls, Spin, conSwifthaulDB_u, clsProduct,
  ComCtrls;

type
  TfrmProductListing = class(TForm)
    btnCheckout: TButton;
    Button2: TButton;
    btnAddToCart: TButton;
    btnRemoveFromCart: TButton;
    btnEditItem: TButton;
    Button6: TButton;
    cmbCompany: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    lblPrice: TLabel;
    lstProducts: TListBox;
    sedQuantity: TSpinEdit;
    tImage: tImage;
    lsvCart: TListView;
    btnClearCart: TButton;
    btnPackages: TButton;
    procedure Button2Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cmbCompanyChange(Sender: TObject);
    procedure lstProductsClick(Sender: TObject);
    procedure sedQuantityChange(Sender: TObject);
    procedure btnAddToCartClick(Sender: TObject);
    procedure btnEditItemClick(Sender: TObject);
    procedure btnRemoveFromCartClick(Sender: TObject);
    procedure btnClearCartClick(Sender: TObject);
    procedure btnCheckoutClick(Sender: TObject);
    procedure btnPackagesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductListing: TfrmProductListing;
  arrSupplierName : array of string;
  arrSupplierID : array of string;
  tSuppliers : TextFile;
  iNumSuppliers : integer;
  objProduct : TProduct;

implementation

uses Swifthaul_u, Swifthaul1_u, Swifthaul3_u, Swifthaul4_u, Swifthaul5_u, Swifthaul6_u;
{$R *.dfm}

procedure TfrmProductListing.btnClearCartClick(Sender: TObject);
begin

lsvCart.Items.Clear;

end;

procedure TfrmProductListing.btnEditItemClick(Sender: TObject);

var
iNewQuantity, iInitialQuantity : integer;
dBasePrice, dNewPrice : double;
sCurrency : string;

begin
  // ==============================================================================
  // Edit the selected item button
  // ==============================================================================

if lsvCart.ItemIndex <> -1 then
begin

iInitialQuantity := StrToInt(lsvCart.Items[lsvCart.ItemIndex].SubItems[0]);

sCurrency := (lsvCart.Items[lsvCart.ItemIndex].SubItems[1]);
sCurrency := StringReplace(sCurrency, 'R', '', [rfReplaceAll]);
sCurrency := StringReplace(sCurrency, #160, '', [rfReplaceAll]);

//sCurrency := StringReplace(sCurrency, ',', '.', [rfReplaceAll]);
dBasePrice := StrToFloat(sCurrency) / iInitialQuantity;

iNewQuantity := StrToInt(InputBox('Edit Quantity', 'What would you like to change the quantity to (1-100): ', ''));
dNewPrice := dBasePrice * iNewQuantity;

lsvCart.Items[lsvCart.ItemIndex].SubItems[0] := IntToStr(iNewQuantity);
lsvCart.Items[lsvCart.ItemIndex].SubItems[1] := FloatToStrF(dNewPrice, ffCurrency, 8, 2);


end;


end;

procedure TfrmProductListing.btnPackagesClick(Sender: TObject);
begin

frmCargoPg.Show;

frmProductListing.Hide;

end;

procedure TfrmProductListing.btnRemoveFromCartClick(Sender: TObject);
begin
  // ==============================================================================
  // Button to delete 1 item in the list
  // ==============================================================================

lsvCart.Items[lsvCart.ItemIndex].Delete;

end;

procedure TfrmProductListing.btnCheckoutClick(Sender: TObject);
begin
  // ==============================================================================
  // The checkout button
  // ==============================================================================

if lsvCart.Items.Count > 0 then
begin

frmCheckout.Show;

frmCheckout.cmbFinallLocation.ItemIndex := 0;
//frmCheckout.redInitialLocation.Text := '';
frmCheckout.edtInitialLocation.Text := 'South Durban Basin (Durban)';

frmProductListing.Hide;

end;



end;

procedure TfrmProductListing.Button2Click(Sender: TObject);
begin
  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;

end; // end of btnExit clicked

procedure TfrmProductListing.btnAddToCartClick(Sender: TObject);

var
dPrice : double;

begin
  // ==============================================================================
  // Add to cart button
  // ==============================================================================
                        {
  lsvCart.ViewStyle := vsReport;

  lsvCart.Columns.Add.Caption := 'Product';
  lsvCart.Columns.Add.Caption := 'Quantity';
  lsvCart.Columns.Add.Caption := 'Price'; }

  with lsvCart.Items.Add do
  begin

  dPrice := objProduct.getPrice * sedQuantity.Value;
//  lsvCart.Items.Add(objProduct.getProduct + #9 + IntToStr(sedQuantity.Value) + #9 + FloatToStrF(dPrice, ffCurrency, 8, 2));

  Caption := objProduct.getProduct;
  SubItems.Add(IntToStr(sedQuantity.Value));
  SubItems.Add(FloatToStrF(dPrice, ffCurrency, 8, 2));

  end;

end;



procedure TfrmProductListing.Button6Click(Sender: TObject);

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

    frmProductListing.sedQuantity.Value := 0;
    frmProductListing.lblPrice.Caption := '<Price>';

    frmProductListing.Hide;

  end; // ask user if they would like to log out of their account

end;


procedure TfrmProductListing.cmbCompanyChange(Sender: TObject);

var
iItemVal : integer;
sID : string;

begin
  // ==============================================================================
  // Companies Combo box
  // ==============================================================================

lstProducts.Clear;

if cmbCompany.ItemIndex = 0 then
begin

dbmSwifthaulDB.tblProducts.First;
while not dbmSwifthaulDB.tblProducts.Eof do
begin

if dbmSwifthaulDB.tblProducts['Deleted'] = False then
begin

lstProducts.Items.Add(dbmSwifthaulDB.tblProducts['Product']);

end;

dbmSwifthaulDB.tblProducts.Next;
end;//end of nested while loop for going through the products table

end//end of if the cmb item index is 0
else
begin

iItemVal := cmbCompany.ItemIndex - 1;
sID :=  arrSupplierID[iItemVal];

dbmSwifthaulDB.tblProducts.First;
while not dbmSwifthaulDB.tblProducts.Eof do
begin

if dbmSwifthaulDB.tblProducts['UserID'] = sID then
begin

if dbmSwifthaulDB.tblProducts['Deleted'] = False then
begin

lstProducts.Items.Add(dbmSwifthaulDB.tblProducts['Product']);

end;

end;//end of nested if statement

dbmSwifthaulDB.tblProducts.Next;
end;//end of while loop for going through the products table of a specific company

end;//end of if the cmb item index is not 0



end;

procedure TfrmProductListing.FormShow(Sender: TObject);

var
iHashPos : integer;
sLine : string;
  I : integer;


begin
  // ==============================================================================
  // Setting up the products page for the user
  // ==============================================================================

  //============================
  //getting suppliers
  //============================
AssignFile(tSuppliers, 'Suppliers.txt');
Reset(tSuppliers);

iNumSuppliers := 0;

sedQuantity.Value := 0;

Reset(tSuppliers);
while not Eof(tSuppliers) do
begin

Readln(tSuppliers, sLine);

Inc(iNumSuppliers);
SetLength(arrSupplierID, iNumSuppliers);
SetLength(arrSupplierName, iNumSuppliers);

iHashPos := Pos('#', sLine);
arrSupplierID[iNumSuppliers - 1] := Copy(sLine, 1, iHashPos - 1);
Delete(sLine, 1, iHashPos);
arrSupplierName[iNumSuppliers - 1] := sLine;

end;
CloseFile(tSuppliers);

//=============================================
//setting up the combo box and products list
//=============================================

cmbCompany.Items.Add('All');
for I := 0 to Length(arrSupplierName) - 1 do
begin

cmbCompany.Items.Add(arrSupplierName[I]);

end;

lstProducts.Clear;

dbmSwifthaulDB.tblProducts.First;
while not dbmSwifthaulDB.tblProducts.Eof do
begin

if dbmSwifthaulDB.tblProducts['Deleted'] = False then
begin

lstProducts.Items.Add(dbmSwifthaulDB.tblProducts['Product']);

end;

dbmSwifthaulDB.tblProducts.Next;
end;

cmbCompany.ItemIndex := 0;

//=======================================
//laying out the carts colomns
//=======================================
  lsvCart.ViewStyle := vsReport;

  if lsvCart.Columns.Count = 0 then
  begin

  lsvCart.Columns.Add.Caption := 'Product';
  lsvCart.Columns.Add.Caption := 'Quantity';
  lsvCart.Columns.Add.Caption := 'Price';

  end;

//=======================================
//setting up the size of the list view
//=======================================

lsvCart.Columns[0].Width := 150;
lsvCart.Columns[1].Width := 60;
lsvCart.Columns[2].Width := 100;

end;

procedure TfrmProductListing.lstProductsClick(Sender: TObject);

var
bFound : boolean;

begin
  // ==============================================================================
  // When a product in the products list is clicked
  // ==============================================================================
  bFound := False;

  dbmSwifthaulDB.tblProducts.First;
  while not (dbmSwifthaulDB.tblProducts.Eof) AND (bFound = False) do
  begin

  if lstProducts.Items[lstProducts.ItemIndex] = dbmSwifthaulDB.tblProducts['Product'] then
  begin
  bFound := True;

  if (bFound = True) AND (dbmSwifthaulDB.tblProducts['Deleted'] = False) then
  begin

  objProduct := TProduct.Create(dbmSwifthaulDB.tblProducts['ProductID'],
    dbmSwifthaulDB.tblProducts['UserID'], dbmSwifthaulDB.tblProducts['Product'],
    dbmSwifthaulDB.tblProducts['Length'], dbmSwifthaulDB.tblProducts['Width'],
    dbmSwifthaulDB.tblProducts['Height'], dbmSwifthaulDB.tblProducts['Price'],
    dbmSwifthaulDB.tblProducts['NumberOfSales'],
    dbmSwifthaulDB.tblProducts['Deleted']);

    lblPrice.Caption := FloatToStrF(objProduct.getPrice * sedQuantity.Value, ffCurrency, 8, 2);

  end;

  end;

  dbmSwifthaulDB.tblProducts.Next;
  end;

  sedQuantity.Value := 1;
  sedQuantity.MinValue := 1;
  sedQuantity.MaxValue := 100;


end;

procedure TfrmProductListing.sedQuantityChange(Sender: TObject);
begin

lblPrice.Caption := FloatToStrF(objProduct.getPrice * sedQuantity.Value, ffCurrency, 8, 2);

end;

// Log out button

end.
