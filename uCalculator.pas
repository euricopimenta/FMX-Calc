unit uCalculator;

interface
  type TOperation = (opNone, opSum, opSubtract, opMultiply, opDivide);
  type TCalculator = Class
    FResult : Double;

    Function Sum (A, B : Double) : Double;
    Function Subtract (A, B : Double) : Double;
    Function Multiply (A, B : Double) : Double;
    Function Divide (A, B : Double) : Double;
    Procedure Clear ;
  End;

implementation

uses
  System.SysUtils;

{ TCalculator }

procedure TCalculator.Clear;
begin
  FResult := 0;
end;

function TCalculator.Divide(A, B: Double): Double;
begin
  if B = 0 then
    raise Exception.Create('Division by zero');

  Result := A/B;
  FResult := Result;
end;

function TCalculator.Multiply(A, B: Double): Double;
begin
  Result := A*B;
  FResult := Result;
end;

function TCalculator.Subtract(A, B: Double): Double;
begin
  Result := A-B;
  FResult := Result;
end;

function TCalculator.Sum(A, B: Double): Double;
begin
  Result := A+B;
  FResult := Result;
end;

end.
