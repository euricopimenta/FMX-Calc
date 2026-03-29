program FMXCalc;

uses
  System.StartUpCopy,
  FMX.Forms,
  CalculatorAPP in 'CalculatorAPP.pas' {frmCalculator},
  uCalculator in 'uCalculator.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmCalculator, frmCalculator);
  Application.Run;
end.
