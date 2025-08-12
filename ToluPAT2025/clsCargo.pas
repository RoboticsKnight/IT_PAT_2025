unit clsCargo;

interface

type
  TCargo = class(TObject)

  private
  fCargoID : string;
  fUserID : string;
  fVehicleID : string;
  fDeliveryStatus : string;
  fLength : double;
  fWidth : double;
  fHeight : double;
  fDateOfShipment : TDate;

  public
  constructor Create(sCargoID: string; sUserID: string; sVehicleID: string; sDeliveryStatus: string; dLength: Double; dWidth: Double; dHeight: Double; tDateOfShipment: TDate);
  function calcSurfaceArea(dLength: Double; dWidth: Double; dHeight: Double) : double;
  function getLength : double;
  function getWidth : double;
  function getHeight : double;

  end;




implementation

{ TCargo }

function TCargo.calcSurfaceArea(dLength, dWidth, dHeight: Double): double;
begin

Result := 2 * ((dLength * dWidth) + (dLength * dHeight) + (dWidth * dHeight));

end;

constructor TCargo.Create(sCargoID, sUserID, sVehicleID,
  sDeliveryStatus: string; dLength, dWidth, dHeight: Double;
  tDateOfShipment: TDate);
begin

fCargoID := sCargoID;
fUserID := sUserID;
fVehicleID := sVehicleID;
fDeliveryStatus := sDeliveryStatus;
fLength := dLength;
fWidth := dWidth;
fHeight := dHeight;
fDateOfShipment := tDateOfShipment;

end;

function TCargo.getHeight: double;
begin

Result := fHeight;

end;

function TCargo.getLength: double;
begin

Result := fLength;

end;

function TCargo.getWidth: double;
begin

Result := fWidth;

end;

end.
