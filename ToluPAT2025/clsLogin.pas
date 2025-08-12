unit clsLogin;

interface

type
  TLogin = class(TObject)

  private
  fUserID : string;
  fUsername : string;
  fAge : integer;
  fUserType : string;
  fPassword : string;
  fEmail : string;
  fDateJoined : TDate;
  fDeleted : integer;

  public
  constructor Create(sID: string; sUsername: string; iAge: integer; sUserType: string; sPassword: string; sEmail: string; tDateJoined: TDate; iDeleted: integer);

  function getUserID : string;
  function getUserType : string;
  function getAge : integer;
  function getDateJoined : TDate;
  function getEmail : string;


  end;


implementation

{ TLogin }

constructor TLogin.Create(sID, sUsername: string; iAge: integer; sUserType,
  sPassword, sEmail: string; tDateJoined: TDate; iDeleted: integer);
begin

fUserID := sID;
fUsername := sUsername;
fAge := iAge;
fUserType := sUserType;
fPassword := sPassword;
fEmail := sEmail;
fDateJoined := tDateJoined;
fDeleted := iDeleted;

end;


function TLogin.getAge: integer;
begin

Result := fAge;

end;

function TLogin.getDateJoined: TDate;
begin

Result := fDateJoined;

end;

function TLogin.getEmail: string;
begin

Result := fEmail;

end;

function TLogin.getUserID: string;
begin

Result := fUserID;

end;

function TLogin.getUserType: string;
begin

Result := fUserType;

end;

end.
