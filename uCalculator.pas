unit uCalculator;

interface
  type TOperation = (opNone, opSum, opSubtract, opMultiply, opDivide);

  type TCalculator = Class
    Private
      FTotal : Double;
      function GetTotal: Double;

    Public
      constructor Create;

      Function Sum (AValue : Double) : Double;
      Function Subtract (AValue : Double) : Double;
      Function Multiply (AValue : Double) : Double;
      Function Divide (AValue : Double) : Double;
      Procedure Clear ;
      Property Total : Double read GetTotal write FTotal;
  End;

implementation

uses
  System.SysUtils;

{ TCalculator }

constructor TCalculator.Create;
begin
  FTotal := 0;
end;

procedure TCalculator.Clear;
begin
  FTotal := 0;
end;

function TCalculator.Divide(AValue: Double): Double;
begin
  if AValue = 0 then
    raise Exception.Create('Division by zero');

  FTotal := FTotal/AValue;
  Result := FTotal;
end;

function TCalculator.GetTotal: Double;
begin
  Result := FTotal;
end;

function TCalculator.Multiply(AValue: Double): Double;
begin
  FTotal := FTotal*AValue;
  Result := FTotal;
end;

function TCalculator.Subtract(AValue: Double): Double;
begin
  FTotal := FTotal-AValue;
  Result := FTotal;
end;

function TCalculator.Sum(AValue: Double): Double;
begin
  FTotal := FTotal+AValue;
  Result := FTotal;
end;

end.
