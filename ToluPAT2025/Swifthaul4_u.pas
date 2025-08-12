unit Swifthaul4_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, jpeg, ExtCtrls, Grids, DBGrids,
  conSwifthaulDB_u, clsLogin, clsProduct, TeEngine, Series, TeeProcs, Chart;

type
  TfrmSupplyMenu = class(TForm)
    btnExit: TButton;
    btnDelete: TButton;
    btnLogOut: TButton;
    dbgProducts: TDBGrid;
    Label1: TLabel;
    lblProducts: TLabel;
    tImage: tImage;
    lblCompanyName: TLabel;
    btnAddProduct: TButton;
    btnEditLength: TButton;
    btnCalcProfit: TButton;
    btnEditWidth: TButton;
    btnEditHeight: TButton;
    btnEditPrice: TButton;
    btnProductsSold: TButton;
    cmbMenus: TComboBox;
    Label4: TLabel;
    edtLength: TEdit;
    Label5: TLabel;
    edtID: TEdit;
    Label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edtHeight: TEdit;
    edtWidth: TEdit;
    Label8: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edtProduct: TEdit;
    edtNumSales: TEdit;
    edtPrice: TEdit;
    edtDeleted: TEdit;
    redInfo: TRichEdit;
    lblInfo: TLabel;
    btnNumProducts: TButton;
    btnReEnable: TButton;
    btnHighestSales: TButton;
    btnLowestSales: TButton;
    pnlProductDetails: TPanel;
    pnlButtons: TPanel;
    chtChart: TChart;
    Series1: TBarSeries;
    Series2: TPieSeries;
    cmbCharts: TComboBox;
    lblCharts: TLabel;
    procedure btnExitClick(Sender: TObject);
    procedure btnLogOutClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddProductClick(Sender: TObject);
    procedure dbgProductsCellClick(Column: TColumn);
    procedure btnEditLengthClick(Sender: TObject);
    procedure btnEditWidthClick(Sender: TObject);
    procedure btnEditHeightClick(Sender: TObject);
    procedure btnEditPriceClick(Sender: TObject);
    procedure btnCalcProfitClick(Sender: TObject);
    procedure btnProductsSoldClick(Sender: TObject);
    procedure btnNumProductsClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnReEnableClick(Sender: TObject);
    procedure btnHighestSalesClick(Sender: TObject);
    procedure btnLowestSalesClick(Sender: TObject);
    procedure cmbMenusChange(Sender: TObject);
    procedure cmbChartsChange(Sender: TObject);
  private
    { Private declarations }
    objLogin: TLogin;
    objProduct: TProduct;

  public
    { Public declarations }
  end;

var
  frmSupplyMenu: TfrmSupplyMenu;
  arrMenus : array[1..2] of string = ('database', 'charts');
  arrCharts : array[1..2] of string = ('Items sold', 'Money made');

implementation

uses Swifthaul_u, Swifthaul1_u, Swifthaul2_u, Swifthaul3_u;
{$R *.dfm}

procedure TfrmSupplyMenu.btnAddProductClick(Sender: TObject);

var
  sPID, sProduct: string;
  dLength, dWidth, dHeight, dPrice: double;

begin

  // ==============================================================================
  // Adding a new product to the table
  // ==============================================================================
  sPID := 'P' + IntToStr(dbmSwifthaulDB.tblProducts.RecordCount + 1);
  sProduct := InputBox('New Product', 'Enter the new product', '');
  dLength := StrToFloat(InputBox('New Product',
      'Enter the length of the new product: ', ''));
  dWidth := StrToFloat(InputBox('New Product',
      'Enter the width of the new product: ', ''));
  dHeight := StrToFloat(InputBox('New Product',
      'Enter the height of the new product: ', ''));
  dPrice := StrToFloat(InputBox('New Product',
      'Enter the price of the new product', ''));

  dbmSwifthaulDB.tblProducts.Insert;

  dbmSwifthaulDB.tblProducts['ProductID'] := sPID;
  dbmSwifthaulDB.tblProducts['UserID'] := objLogin.getUserID;
  dbmSwifthaulDB.tblProducts['Product'] := sProduct;
  dbmSwifthaulDB.tblProducts['Length'] := dLength;
  dbmSwifthaulDB.tblProducts['Width'] := dWidth;
  dbmSwifthaulDB.tblProducts['Height'] := dHeight;
  dbmSwifthaulDB.tblProducts['Price'] := dPrice;
  dbmSwifthaulDB.tblProducts['NumberOfSales'] := 0;
  dbmSwifthaulDB.tblProducts['Deleted'] := False;

  dbmSwifthaulDB.tblProducts.Post;

  // Refreshing the database
  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.SQL.Text :=
      'SELECT * FROM tblProducts WHERE UserID=''' + objLogin.getUserID + '''';
    qryQuery.Open;

  end; // end of with

  ShowMessage('The product was successfully added.');

end;

procedure TfrmSupplyMenu.btnNumProductsClick(Sender: TObject);

var
  iNumProducts: Integer;

begin

  // ==============================================================================
  // Button for calculating the total productts sold by the business
  // ==============================================================================
  iNumProducts := 0;

  redInfo.Clear;

  dbmSwifthaulDB.tblProducts.First;
  while not dbmSwifthaulDB.tblProducts.Eof do
  begin

    if dbmSwifthaulDB.tblProducts['UserID'] = objLogin.getUserID then
    begin

      Inc(iNumProducts);

    end; // end of if statement

    dbmSwifthaulDB.tblProducts.Next;
  end; // end of while loop

  redInfo.Lines.Add('The number of your companies products in the system: ' +
      IntToStr(iNumProducts));

end;

procedure TfrmSupplyMenu.btnExitClick(Sender: TObject);
begin
  // ==============================================================================
  // Exit app button
  // ==============================================================================
  Application.Terminate;

end;

procedure TfrmSupplyMenu.btnDeleteClick(Sender: TObject);
begin

  // ==============================================================================
  // Delete button
  // ==============================================================================

  if dbmSwifthaulDB.tblProducts['Deleted'] = True then
  begin

    ShowMessage('This product has already been removed from the list.');

  end
  else
  begin

    if MessageDlg('Are you sure you would like to delete this product?',
      mtConfirmation, mbYesNo, 0) = mrYes then
    begin

      // editing deleted status
      with dbmSwifthaulDB.qryQuery do
      begin

        Edit;
        FieldByName('Deleted').AsBoolean := True;
        Post;

      end;

      // Refreshing the database
      with dbmSwifthaulDB do
      begin

        qryQuery.Close;
        qryQuery.Open;

      end; // end of with

      ShowMessage('Product was successfully deleted.');

    end
    else
    begin

    end; // end of nested if

  end; // end of if statement

end; // end of btnExit clicked

procedure TfrmSupplyMenu.btnCalcProfitClick(Sender: TObject);

var
  dProfit: double;

begin
  // ==============================================================================
  // Button for calculating the total profit earned by the business
  // ==============================================================================
  dProfit := 0;

  redInfo.Clear;

  dbmSwifthaulDB.tblProducts.First;
  while not dbmSwifthaulDB.tblProducts.Eof do
  begin

    if dbmSwifthaulDB.tblProducts['UserID'] = objLogin.getUserID then
    begin

      dProfit := dProfit +
        (dbmSwifthaulDB.tblProducts['Price']
          * dbmSwifthaulDB.tblProducts['NumberOfSales']);

    end; // end of if statement

    dbmSwifthaulDB.tblProducts.Next;
  end; // end of while loop

  redInfo.Lines.Add('The total profit earned by your company: ' + FloatToStrF
      (dProfit, ffCurrency, 8, 2));

end;

procedure TfrmSupplyMenu.btnEditHeightClick(Sender: TObject);
var
  dHeight: double;

begin

  // ==============================================================================
  // Edit height button
  // ==============================================================================

  dHeight := StrToFloat(InputBox('Edit Height',
      'What would you like to change the height of the box of your product to:'
        , ''));

  objProduct.setLength(dHeight);

  // editing length
  with dbmSwifthaulDB.qryQuery do
  begin

    Edit;
    FieldByName('Height').AsFloat := objProduct.getHeight;
    Post;

  end;

  // Refreshing the database
  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.Open;

  end; // end of with

  ShowMessage('Height was successfully changed.');

end;

procedure TfrmSupplyMenu.btnEditLengthClick(Sender: TObject);

var
  dLength: double;

begin

  // ==============================================================================
  // Edit length button
  // ==============================================================================

  dLength := StrToFloat(InputBox('Edit Length',
      'What would you like to change the length of the box of your product to:'
        , ''));

  objProduct.setLength(dLength);

  // editing length
  with dbmSwifthaulDB.qryQuery do
  begin

    Edit;
    FieldByName('Length').AsFloat := objProduct.getLength;
    Post;

  end;

  // Refreshing the database
  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.Open;

  end; // end of with

  ShowMessage('Length was successfully changed.');

end;

procedure TfrmSupplyMenu.btnEditPriceClick(Sender: TObject);
var
  dPrice: double;

begin

  // ==============================================================================
  // Edit price button
  // ==============================================================================

  dPrice := StrToFloat(InputBox('Edit Price',
      'What would you like to change the price of the box of your product to:',
      ''));

  objProduct.setPrice(dPrice);

  // editing length
  with dbmSwifthaulDB.qryQuery do
  begin

    Edit;
    FieldByName('Price').AsFloat := objProduct.getPrice;
    Post;

  end;

  // Refreshing the database
  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.Open;

  end; // end of with

  ShowMessage('Price was successfully changed.');

end;

// end of edit length button

procedure TfrmSupplyMenu.btnLogOutClick(Sender: TObject);

var
  sUsername, sPassword: string;

begin

  if MessageDlg('Are you sure you would like to log out of your account?',
    mtConfirmation, mbYesNo, 0) = mrYes then
  begin

    frmLogin.Show;

    // Change the focus when user leaves
    frmLogin.btnExit.SetFocus;

    // Change the focus when user leaves
    frmLogin.btnExit.SetFocus;

    // check files to see if the user that was last logged in was remembered for easy log in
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
      frmLogin.chkRememberLogin.Checked := True;

    end;

    frmSupplyMenu.Hide;

  end; // ask user if they would like to log out of their account

end;

procedure TfrmSupplyMenu.btnEditWidthClick(Sender: TObject);
var
  dWidth: double;

begin

  // ==============================================================================
  // Edit width button
  // ==============================================================================

  dWidth := StrToFloat(InputBox('Edit Width',
      'What would you like to change the width of the box of your product to:',
      ''));

  objProduct.setWidth(dWidth);

  // editing width
  with dbmSwifthaulDB.qryQuery do
  begin

    Edit;
    FieldByName('Width').AsFloat := objProduct.getWidth;
    Post;

  end;

  // Refreshing the database
  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.Open;

  end; // end of with

  ShowMessage('Width was successfully changed.');

end;

procedure TfrmSupplyMenu.btnHighestSalesClick(Sender: TObject);

var
  iNumSales: Integer;
  sProduct: string;

begin

  // ==============================================================================
  // Button for the product with the highest sales
  // ==============================================================================

  redInfo.Clear;

  iNumSales := 0;

  dbmSwifthaulDB.tblProducts.First;
  while not dbmSwifthaulDB.tblProducts.Eof do
  begin

    if dbmSwifthaulDB.tblProducts['UserID'] = objLogin.getUserID then
    begin

      if iNumSales < dbmSwifthaulDB.tblProducts['NumberOfSales'] then
      begin

        iNumSales := dbmSwifthaulDB.tblProducts['NumberOfSales'];
        sProduct := dbmSwifthaulDB.tblProducts['Product'];

      end; // checking which product is greater

    end; // end of if statement for checking the user ID in the database

    dbmSwifthaulDB.tblProducts.Next;
  end; // end of while loop

  redInfo.Lines.Add(sProduct + ' is the product with the highest sales.');

end;

procedure TfrmSupplyMenu.btnLowestSalesClick(Sender: TObject);
var
  iNumSales: Integer;
  sProduct: string;

begin

  // ==============================================================================
  // Button for the product with the lowest sales
  // ==============================================================================

  redInfo.Clear;

  iNumSales := MaxInt;

  dbmSwifthaulDB.tblProducts.First;
  while not dbmSwifthaulDB.tblProducts.Eof do
  begin

    if dbmSwifthaulDB.tblProducts['UserID'] = objLogin.getUserID then
    begin

      if iNumSales > dbmSwifthaulDB.tblProducts['NumberOfSales'] then
      begin

        iNumSales := dbmSwifthaulDB.tblProducts['NumberOfSales'];
        sProduct := dbmSwifthaulDB.tblProducts['Product'];

      end; // checking which product is greater

    end; // end of if statement for checking the user ID in the database

    dbmSwifthaulDB.tblProducts.Next;
  end; // end of while loop

  redInfo.Lines.Add(sProduct + ' is the product with the lowest sales.');

end;

procedure TfrmSupplyMenu.btnProductsSoldClick(Sender: TObject);
var
  iTotalSold: Integer;

begin
  // ==============================================================================
  // Button for calculating the total productts sold by the business
  // ==============================================================================
  iTotalSold := 0;

  redInfo.Clear;

  dbmSwifthaulDB.tblProducts.First;
  while not dbmSwifthaulDB.tblProducts.Eof do
  begin

    if dbmSwifthaulDB.tblProducts['UserID'] = objLogin.getUserID then
    begin

      iTotalSold := iTotalSold + dbmSwifthaulDB.tblProducts['NumberOfSales'];

    end; // end of if statement

    dbmSwifthaulDB.tblProducts.Next;
  end; // end of while loop

  redInfo.Lines.Add('The number of products sold by your company: ' + IntToStr
      (iTotalSold));

end;

procedure TfrmSupplyMenu.btnReEnableClick(Sender: TObject);
begin


  // ==============================================================================
  // Re-enable button
  // ==============================================================================

  if dbmSwifthaulDB.qryQuery['Deleted'] = False then
  begin

    ShowMessage('This product is already active in the list.');

  end
  else
  begin

    if MessageDlg('Are you sure you would like to re-enable this product?',
      mtConfirmation, mbYesNo, 0) = mrYes then
    begin

      // editing deleted status
      with dbmSwifthaulDB.qryQuery do
      begin

        Edit;
        FieldByName('Deleted').AsBoolean := False;
        Post;

      end;

      // Refreshing the database
      with dbmSwifthaulDB do
      begin

        qryQuery.Close;
        qryQuery.Open;

      end; // end of with

      ShowMessage('Product was successfully deleted.');

    end
    else
    begin

    end; // end of nested if

  end; // end of if statement

end;

procedure TfrmSupplyMenu.cmbChartsChange(Sender: TObject);

var
  iPos: Integer;

begin

  iPos := 0;

  case cmbCharts.ItemIndex of

    0:
      begin

        // setting up the charts
        chtChart.Series[0].Active := True;
        chtChart.Series[0].Clear;
        chtChart.Series[1].Active := False;
        chtChart.Title.Caption := 'Products Sold';
        chtChart.LeftAxis.Title.Caption := 'Amount sold';

        dbmSwifthaulDB.qryQuery.First;
        while not dbmSwifthaulDB.qryQuery.Eof do
        begin

          chtChart.Series[0].AddXY(iPos,
            dbmSwifthaulDB.qryQuery['NumberOfSales'],
            dbmSwifthaulDB.qryQuery['Product'], RGB(random(255), random(255),
              random(255)));

          iPos := iPos + 5;

          dbmSwifthaulDB.qryQuery.Next;
        end;

        // first series is for sold items second one is for money gained

      end;

    1:
      begin

        // setting up the charts
        chtChart.Series[0].Active := False;
        chtChart.Series[1].Active := True;
        chtChart.Series[1].Clear;
        chtChart.Title.Caption := 'Money made by each product';

        dbmSwifthaulDB.qryQuery.First;
        while not dbmSwifthaulDB.qryQuery.Eof do
        begin

          chtChart.Series[1].Add
            ((dbmSwifthaulDB.qryQuery['Price'] * dbmSwifthaulDB.qryQuery
                ['NumberOfSales']), dbmSwifthaulDB.qryQuery['Product'],
            RGB(random(255), random(255), random(255)));

          dbmSwifthaulDB.qryQuery.Next;
        end; // end of while loop

      end;

  end;

end;

procedure TfrmSupplyMenu.cmbMenusChange(Sender: TObject);
begin

  // =============================================================================
  // Combo box for the different menus
  // =============================================================================

  case cmbMenus.ItemIndex of

    0:
      begin

        lblInfo.Visible := True;
        redInfo.Visible := True;
        lblProducts.Visible := True;
        dbgProducts.Visible := True;
        pnlButtons.Visible := True;
        pnlProductDetails.Visible := True;

        // chart visibility
        chtChart.Visible := False;
        cmbCharts.Visible := False;
        lblCharts.Visible := False;

      end;

    1:
      begin

        lblInfo.Visible := False;
        redInfo.Visible := False;
        lblProducts.Visible := False;
        dbgProducts.Visible := False;
        pnlButtons.Visible := False;
        pnlProductDetails.Visible := False;

        // chart visibility
        chtChart.Visible := True;
        cmbCharts.Visible := True;
        lblCharts.Visible := True;

      end;

  end;

end;

procedure TfrmSupplyMenu.dbgProductsCellClick(Column: TColumn);
begin

  // =============================================================================
  // When a cell is clicked
  // =============================================================================

  objProduct := TProduct.Create(dbmSwifthaulDB.qryQuery['ProductID'],
    dbmSwifthaulDB.qryQuery['UserID'], dbmSwifthaulDB.qryQuery['Product'],
    dbmSwifthaulDB.qryQuery['Length'], dbmSwifthaulDB.qryQuery['Width'],
    dbmSwifthaulDB.qryQuery['Height'], dbmSwifthaulDB.qryQuery['Price'],
    dbmSwifthaulDB.qryQuery['NumberOfSales'],
    dbmSwifthaulDB.qryQuery['Deleted']);

  // record details
  edtID.Text := dbmSwifthaulDB.qryQuery['ProductID'];
  edtProduct.Text := dbmSwifthaulDB.qryQuery['Product'];
  edtDeleted.Text := dbmSwifthaulDB.qryQuery['Deleted'];
  edtLength.Text := FloatToStrF(objProduct.getLength, ffFixed, 8, 2);
  edtWidth.Text := FloatToStrF(objProduct.getWidth, ffFixed, 8, 2);
  edtHeight.Text := FloatToStrF(objProduct.getHeight, ffFixed, 8, 2);
  edtNumSales.Text := IntToStr(objProduct.getNumSales);
  edtPrice.Text := FloatToStrF(objProduct.getPrice, ffCurrency, 8, 2);

end;

procedure TfrmSupplyMenu.FormShow(Sender: TObject);

var
  iPos: Integer;
  I: Integer;

begin


  for I := 1 to 2 do
  begin

  // setting up combo box for menus
  cmbMenus.Items.Add(arrMenus[I]);

  // setting up combo box charts
  cmbCharts.Items.Add(arrCharts[I]);

  end;


  {cmbMenus.Items.Add('database');
  cmbMenus.Items.Add('charts');}

  {cmbCharts.Items.Add('Items sold');
  cmbCharts.Items.Add('Money made');}

  cmbCharts.ItemIndex := 0;

  objLogin := TLogin.Create(dbmSwifthaulDB.tblUsers['UserID'],
    dbmSwifthaulDB.tblUsers['Username'], dbmSwifthaulDB.tblUsers['Age'],
    dbmSwifthaulDB.tblUsers['UserType'], dbmSwifthaulDB.tblUsers['Password'],
    dbmSwifthaulDB.tblUsers['Email'], dbmSwifthaulDB.tblUsers['DateJoined'],
    dbmSwifthaulDB.tblUsers['Deleted']);


  // =============================================================================
  // Show DB tables
  // =============================================================================
  // cmbDatabase.ItemIndex := 0;
  // dbgProducts.DataSource := dbmSwifthaulDB.dscProducts;

  // connect dbgrid to datasource
  dbgProducts.DataSource := dbmSwifthaulDB.dscQuery;

  // making sure the database is showing the products for the current company viewing
  with dbmSwifthaulDB do
  begin

    qryQuery.Close;
    qryQuery.SQL.Text :=
      'SELECT * FROM tblProducts WHERE UserID=''' + objLogin.getUserID + '''';
    qryQuery.Open;

  end; // end of with

  // setting up the charts
  chtChart.Title.Caption := 'Products Sold';
  chtChart.LeftAxis.Title.Caption := 'Amount sold';

  iPos := 0;

  with chtChart do
  begin

    dbmSwifthaulDB.qryQuery.First;
    while not dbmSwifthaulDB.qryQuery.Eof do
    begin

      chtChart.Series[0].AddXY(iPos, dbmSwifthaulDB.qryQuery['NumberOfSales'],
        dbmSwifthaulDB.qryQuery['Product'], RGB(random(255), random(255),
          random(255)));

      iPos := iPos + 5;

      dbmSwifthaulDB.qryQuery.Next;
    end;

  end; // end of with
  // first series is for sold items second one is for money gained

end;

// Log out button

end.
