unit clsVehicle;

interface

type
  TVehicle = class(TObject)

  private
  fVehicleID : string;
  fLicensePlate : string;
  fCategory : string;
  fInitialLocation : string;
  fFinalLocation : string;
  fVehicleAverageSpeed : Integer;
  fAvailableSpace : Double;
  fFuelAmt : Double;
  fFuelConsumption : Double;
  fDeleted : boolean;

  public
  constructor Create(sVehicleID: string; sLicensePlate: string; sCategory: string; sInitialLocation: string; sFinalLocation: string; iAveSpeed: integer; dAvailableSpace: double; dFuelAmt: double; dFuelConsumption: double; bDeleted: boolean);
  function calcEstimatedTime(dDistance: Double; iSpeed: integer): Double;
  function getVehicleID : string;
  function getInitialLocation : string;
  function getFinalLocation : string;
  function getVehicleAverageSpeed : integer;
  function getFuelAmt: Double;
  function getLicensePlate: string;
  function getCategory: string;
  function getAvailableSpace: Double;

  procedure setCategory(sCategory: string);
  procedure updateAvailableSpace(dCargoSize: Double);

  end;
implementation

{ TVehicle }



function TVehicle.calcEstimatedTime(dDistance: Double; iSpeed: integer): Double;

var
dCalc : double;

begin

dCalc := ((dDistance * 1000) / iSpeed) / 60 / 60 / 24;


Result := dCalc;

end;

constructor TVehicle.Create(sVehicleID, sLicensePlate, sCategory,
  sInitialLocation, sFinalLocation: string; iAveSpeed: integer; dAvailableSpace,
  dFuelAmt, dFuelConsumption: double; bDeleted: boolean);
begin

fVehicleID := sVehicleID;
fLicensePlate := sLicensePlate;
fCategory := sCategory;
fInitialLocation := sInitialLocation;
fFinalLocation := sFinalLocation;
fVehicleAverageSpeed := iAveSpeed;
fAvailableSpace := dAvailableSpace;
fFuelAmt := dFuelAmt;
fFuelConsumption := dFuelConsumption;
fDeleted := bDeleted;


end;

function TVehicle.getAvailableSpace: Double;
begin

Result := fAvailableSpace;

end;

function TVehicle.getCategory: string;
begin

Result := fCategory;

end;

function TVehicle.getFinalLocation: string;
begin

Result := fFinalLocation;

end;

function TVehicle.getFuelAmt: Double;
begin

Result := fFuelAmt;

end;

function TVehicle.getInitialLocation: string;
begin

Result := fInitialLocation;

end;

function TVehicle.getLicensePlate: string;
begin

Result := fLicensePlate;

end;

function TVehicle.getVehicleAverageSpeed: integer;
begin

Result := fVehicleAverageSpeed;

end;

function TVehicle.getVehicleID: string;
begin

Result := fVehicleID;

end;

procedure TVehicle.setCategory(sCategory: string);
begin

//===============================

end;

procedure TVehicle.updateAvailableSpace(dCargoSize: Double);
begin

fAvailableSpace := fAvailableSpace - dCargoSize;

end;

end.
