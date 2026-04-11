unit CalculatorAPP;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Effects,
  FMX.StdCtrls, FMX.Objects, FMX.Controls.Presentation, uCalculator;

type
  TfrmCalculator = class(TForm)
    pnlMain: TPanel;
    rectDisplay: TRectangle;
    rectDisplay_Result: TRectangle;
    Rectangle1: TRectangle;
    btnClear: TRectangle;
    lblClear: TLabel;
    InnerGlowEffect1: TInnerGlowEffect;
    btnDivision: TRectangle;
    lblDivision: TLabel;
    InnerGlowEffect2: TInnerGlowEffect;
    btnPercent: TRectangle;
    lblPercent: TLabel;
    InnerGlowEffect3: TInnerGlowEffect;
    btnMultiply: TRectangle;
    lblMultiply: TLabel;
    InnerGlowEffect4: TInnerGlowEffect;
    btnNum7: TRectangle;
    lblNum7: TLabel;
    InnerGlowEffect5: TInnerGlowEffect;
    btnNum9: TRectangle;
    lblNum9: TLabel;
    InnerGlowEffect6: TInnerGlowEffect;
    btnNum8: TRectangle;
    lblNum8: TLabel;
    InnerGlowEffect7: TInnerGlowEffect;
    btnMinus: TRectangle;
    lblMinus: TLabel;
    InnerGlowEffect8: TInnerGlowEffect;
    btnNum4: TRectangle;
    lblNum4: TLabel;
    InnerGlowEffect9: TInnerGlowEffect;
    btnNum6: TRectangle;
    lblNum6: TLabel;
    InnerGlowEffect10: TInnerGlowEffect;
    btnNum5: TRectangle;
    lblNum5: TLabel;
    InnerGlowEffect11: TInnerGlowEffect;
    btnPlus: TRectangle;
    lblPlus: TLabel;
    InnerGlowEffect12: TInnerGlowEffect;
    btnNum1: TRectangle;
    lblNum1: TLabel;
    InnerGlowEffect13: TInnerGlowEffect;
    btnNum3: TRectangle;
    lblNum3: TLabel;
    InnerGlowEffect14: TInnerGlowEffect;
    btnNum2: TRectangle;
    lblNum2: TLabel;
    InnerGlowEffect15: TInnerGlowEffect;
    btnNum0: TRectangle;
    lblNum0: TLabel;
    InnerGlowEffect17: TInnerGlowEffect;
    btnDot: TRectangle;
    lblDot: TLabel;
    InnerGlowEffect18: TInnerGlowEffect;
    btnNum00: TRectangle;
    lblNum00: TLabel;
    InnerGlowEffect19: TInnerGlowEffect;
    btnResult: TRectangle;
    lblBtnResult: TLabel;
    InnerGlowEffect20: TInnerGlowEffect;
    lblDisplayResult: TLabel;
    lblCounting: TLabel;
    procedure btnNum0Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure btnPlusClick(Sender: TObject);
    procedure btnResultClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNum00Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure btnMinusClick(Sender: TObject);
    procedure btnMultiplyClick(Sender: TObject);
    procedure btnDivisionClick(Sender: TObject);

  private
    { Private declarations }
    FStrInput : String;
    FInput : Double;
    FOperation : TOperation;
    FStrNumberB : String;
    FNumberB : Double;
    FTotal : Double;
    FCalc : TCalculator;

    Procedure addNumber (ANum : String);
    Procedure SetOperation (AOperator : TOperation);
    Procedure Execute;
    Procedure Clear;
    Procedure UpdateDisplay;

  public

  end;

var
  frmCalculator: TfrmCalculator;

implementation

{$R *.fmx}

{ TfrmCalculator }

procedure TfrmCalculator.FormCreate(Sender: TObject);
begin
  FCalc := TCalculator.Create;
  Clear;
end;

procedure TfrmCalculator.addNumber(ANum: String);
begin

  if FStrInput = '0' then
    FStrInput := ANum
  else
    FStrInput := FStrInput + ANum;

  UpdateDisplay;
end;

procedure TfrmCalculator.btnClearClick(Sender: TObject);
begin
  Clear;
end;

procedure TfrmCalculator.btnDivisionClick(Sender: TObject);
begin
  SetOperation(opDivide);
end;

procedure TfrmCalculator.btnMinusClick(Sender: TObject);
begin
  SetOperation(opSubtract);
end;

procedure TfrmCalculator.btnMultiplyClick(Sender: TObject);
begin
  SetOperation(opMultiply);
end;

procedure TfrmCalculator.btnPlusClick(Sender: TObject);
begin
  SetOperation(opSum);
end;

procedure TfrmCalculator.btnResultClick(Sender: TObject);
begin
  Execute;
end;

procedure TfrmCalculator.btnNum00Click(Sender: TObject);
begin
  addNumber('00');
end;

procedure TfrmCalculator.btnNum0Click(Sender: TObject);
begin
  if FStrInput = '0' then
    Exit;

  addNumber('0');
end;

procedure TfrmCalculator.btnNum1Click(Sender: TObject);
begin
  addNumber('1');
end;

procedure TfrmCalculator.btnNum2Click(Sender: TObject);
begin
  addNumber('2');
end;

procedure TfrmCalculator.btnNum3Click(Sender: TObject);
begin
  addNumber('3');
end;

procedure TfrmCalculator.btnNum4Click(Sender: TObject);
begin
  addNumber('4');
end;

procedure TfrmCalculator.btnNum5Click(Sender: TObject);
begin
  addNumber('5');
end;

procedure TfrmCalculator.btnNum6Click(Sender: TObject);
begin
  addNumber('6');
end;

procedure TfrmCalculator.btnNum7Click(Sender: TObject);
begin
  addNumber('7');
end;

procedure TfrmCalculator.btnNum8Click(Sender: TObject);
begin
  addNumber('8');
end;

procedure TfrmCalculator.btnNum9Click(Sender: TObject);
begin
  addNumber('9');
end;

procedure TfrmCalculator.Clear;
begin
  FTotal := 0;
  FStrInput := '0';
  FOperation := opNone;
  UpdateDisplay;
end;

procedure TfrmCalculator.Execute;
var
  LInput : Double;
begin
  LInput := StrToFloat(FStrInput);

  case FOperation of
    opNone: FCalc.Total := LInput;
    opSum: FCalc.Sum(LInput);
    opSubtract: FCalc.Subtract(LInput);
    opMultiply: FCalc.Multiply(LInput);
    opDivide: FCalc.Divide(LInput);
  end;
  FTotal := FCalc.Total;
  UpdateDisplay;

end;

procedure TfrmCalculator.SetOperation(AOperator: TOperation);
begin
  if (FOperation = opNone)  then
    begin
      FOperation := AOperator;
      FTotal := StrToFloat(FStrInput);
      FCalc.Total := FTotal;
      FStrInput := '0';
    end
  else
    begin
      Execute;
      FStrInput := '0';
      UpdateDisplay;
    end;

end;

procedure TfrmCalculator.UpdateDisplay;
begin
  lblCounting.Text := FStrInput;
  lblDisplayResult.Text := FloatToStr(FTotal);

end;

end.
