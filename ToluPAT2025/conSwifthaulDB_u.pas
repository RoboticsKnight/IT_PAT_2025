unit conSwifthaulDB_u;

interface

uses
  SysUtils, Classes, ADODB, DB;

type
  TdbmSwifthaulDB = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    //Declare objects
    conSwifthaul : TADOConnection;//connect to database

    //table connections
    tblUsers : TADOTable;
    tblProducts : TADOTable;
    tblPackaged : TADOTable;
    tblCargo : TADOTable;
    tblVehicles : TADOTable;

    dscUsers, dscProducts, dscPackaged, dscCargo, dscVehicles : TDataSource;

    //ADO quary set up
    qryQuery : TADOQuery;
    dscQuery : TDataSource;


  end;

var
  dbmSwifthaulDB: TdbmSwifthaulDB;

implementation

{$R *.dfm}

procedure TdbmSwifthaulDB.DataModuleCreate(Sender: TObject);
begin

//create objects

conSwifthaul := TADOConnection.Create(dbmSwifthaulDB);

//database objects
tblUsers := TADOTable.Create(dbmSwifthaulDB);
tblProducts := TADOTable.Create(dbmSwifthaulDB);
tblPackaged := TADOTable.Create(dbmSwifthaulDB);
tblCargo := TADOTable.Create(dbmSwifthaulDB);
tblVehicles := TADOTable.Create(dbmSwifthaulDB);

dscUsers := TDataSource.Create(dbmSwifthaulDB);
dscProducts := TDataSource.Create(dbmSwifthaulDB);
dscPackaged := TDataSource.Create(dbmSwifthaulDB);
dscCargo := TDataSource.Create(dbmSwifthaulDB);
dscVehicles := TDataSource.Create(dbmSwifthaulDB);


//Create ado query object
qryQuery := TADOQuery.Create(dbmSwifthaulDB);
dscQuery := TDataSource.Create(dbmSwifthaulDB);


//connection setup
conSwifthaul.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=SwifthaulDB.mdb;Mode=ReadWrite;Persist Security Info=False';
conSwifthaul.LoginPrompt := FALSE;
conSwifthaul.Open();

//table setups
tblUsers.Connection := conSwifthaul;
tblUsers.TableName := 'tblUsers';

tblProducts.Connection := conSwifthaul;
tblProducts.TableName := 'tblProducts';

tblPackaged.Connection := conSwifthaul;
tblPackaged.TableName := 'tblPackaged';

tblCargo.Connection := conSwifthaul;
tblCargo.TableName := 'tblCargo';

tblVehicles.Connection := conSwifthaul;
tblVehicles.TableName := 'tblVehicles';

//connect adoquery to connection
qryQuery.Connection := conSwifthaul;

//data source setup
dscUsers.DataSet := tblUsers;
dscProducts.DataSet := tblProducts;
dscPackaged.DataSet := tblPackaged;
dscCargo.DataSet := tblCargo;
dscVehicles.DataSet := tblVehicles;


//connect datasource to ado query
dscQuery.DataSet := qryQuery;


//open database tables
tblUsers.Open;
tblProducts.Open;
tblPackaged.Open;
tblCargo.Open;
tblVehicles.Open;

end;

end.
