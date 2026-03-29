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

  private
    { Private declarations }
    FStrNumberA : String;
    FNumberA : Double;
    FOperation : TOperation;
    FStrNumberB : String;
    FNumberB : Double;
    FResult : Double;

    Procedure addNumber (ANum : String);
    Procedure SetOperation (AOperator : TOperation);
    Procedure SetResult;
    Procedure GetResult;
    Procedure Clear;
    Procedure UpdateDisplay;

  public
    LCalc : TCalculator;
  end;

var
  frmCalculator: TfrmCalculator;

implementation

{$R *.fmx}
{$R *.Surface.fmx MSWINDOWS}
{$R *.Windows.fmx MSWINDOWS}

{ TfrmCalculator }

procedure TfrmCalculator.addNumber(ANum: String);
begin
  if FOperation = opNone then
    begin
      if FStrNumberA = '0' then
        FStrNumberA := ANum
      else
        FStrNumberA := FStrNumberA + ANum;
    end
  else
    begin
      if FStrNumberB = '0' then
        FStrNumberB := ANum
      else
        FStrNumberB := FStrNumberB + ANum;
    end;

  UpdateDisplay;
end;

procedure TfrmCalculator.btnClearClick(Sender: TObject);
begin
  Clear;
end;

procedure TfrmCalculator.btnNum0Click(Sender: TObject);
begin
  if FStrNumberA = '0' then
    Exit;

  if FOperation = opNone then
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

procedure TfrmCalculator.btnPlusClick(Sender: TObject);
begin
  SetOperation(opSum);
end;

procedure TfrmCalculator.btnResultClick(Sender: TObject);
begin
  GetResult;
  //UpdateDisplay;
end;

procedure TfrmCalculator.Clear;
begin
  FResult := 0;
  FStrNumberA := '0';
  FStrNumberB := '0';
  FOperation := opNone;
  UpdateDisplay;
end;

procedure TfrmCalculator.FormCreate(Sender: TObject);
begin
  LCalc := TCalculator.Create;
  Clear;
end;

procedure TfrmCalculator.GetResult;
begin
  FNumberB := StrToFloat(FStrNumberB);

  case FOperation of
    opNone: exit ;
    opSum: LCalc.Sum(FNumberA,FNumberB);
    opSubtract: ;
    opMultiply: ;
    opDivide: ;
  end;
  FResult := LCalc.FResult;
  lblDisplayResult.Text := FloatToStr(FResult);

  FOperation := opNone;
end;

procedure TfrmCalculator.SetOperation(AOperator: TOperation);
begin
  if (FOperation = opNone) and (FResult = 0) then
  begin
    FOperation := AOperator;
    FNumberA := StrToFloat(FStrNumberA);
  end;

end;

procedure TfrmCalculator.SetResult;
begin
  If FOperation = opNone
    then exit;

end;

procedure TfrmCalculator.UpdateDisplay;
begin
  if FOperation = opNone then
    lblCounting.Text := FStrNumberA
  else
    lblCounting.Text := FStrNumberB;

end;

end.
