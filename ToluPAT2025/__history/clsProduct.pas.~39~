unit clsProduct;

interface

type
  TProduct = class(TObject)

  private
  fProductID : string;
  fUserID : string;
  fProduct : string;
  fLength : Double;
  fWidth : Double;
  fHeight : Double;
  fPrice : Double;
  fNumSales : integer;
  fDeleted : boolean;

  public
  constructor Create(sProductID: string; sUserID: string; sProduct: string; dLength: Double; dWidth: Double; dHeight: Double; dPrice: Double; iNumSales: Integer; bDeleted: Boolean);
  function getProductID : string;
  function getUserID : string;
  function getProduct : string;
  function getLength : double;
  function getWidth : double;
  function getHeight : double;
  function getPrice : double;
  function calcSize(dLength: Double; dWidth: Double; dHeight: Double) : double;
  function getNumSales : integer;


  procedure setLength(dLength: double);
  procedure setWidth(dWidth: double);
  procedure setHeight(dHeight: double);
  procedure setPrice(dPrice: double);
  procedure updateNumSales(iQuantity: integer);

  end;

implementation

{ TProduct }

function TProduct.calcSize(dLength, dWidth, dHeight: Double): double;
begin

Result := (2*(dLength * dWidth)) + (2*(dWidth * dHeight)) + (2*(dLength * dHeight));

end;

constructor TProduct.Create(sProductID, sUserID, sProduct: string; dLength,
  dWidth, dHeight, dPrice: Double; iNumSales: Integer; bDeleted: Boolean);
begin

fProductID := sProductID;
fUserID := sUserID;
fProduct := sProduct;
fLength := dLength;
fWidth := dWidth;
fHeight := dHeight;
fPrice := dPrice;
fNumSales := iNumSales;
fDeleted := bDeleted;

end;

function TProduct.getHeight: double;
begin

Result := fHeight;

end;

function TProduct.getLength: double;
begin

Result := fLength;

end;

function TProduct.getNumSales: integer;
begin

Result := fNumSales;

end;

function TProduct.getPrice: double;
begin

Result := fPrice;

end;

function TProduct.getProduct: string;
begin

Result := fProduct;

end;

function TProduct.getProductID: string;
begin

Result := fProductID;

end;

function TProduct.getUserID: string;
begin

Result := fUserID;

end;

function TProduct.getWidth: double;
begin

Result := fWidth;

end;

{function TProduct.getProducer: string;
begin



end;}

procedure TProduct.setHeight(dHeight: double);
begin

fHeight := dHeight;

end;

procedure TProduct.setLength(dLength: double);
begin

fLength := dLength;

end;

procedure TProduct.setPrice(dPrice: double);
begin

fPrice := dPrice;
//change in DB as well

end;

procedure TProduct.setWidth(dWidth: double);
begin

fWidth := dWidth;

end;

procedure TProduct.updateNumSales(iQuantity: integer);
begin

fNumSales := fNumSales + iQuantity;

end;

end.
