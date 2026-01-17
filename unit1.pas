unit Unit1;

{$mode objfpc}{$H+}

interface

{$IFDEF Windows}
uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
  process, Windows;
{$ENDIF}
{$IFDEF LINUX}
uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
  process, LCLIntf, LCLType;
{$ENDIF}

type

  { TfrmMain }

  TfrmMain = class(TForm)
    edtInput: TEdit;
    lblInstruction: TLabel;
    procedure edtInputKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
  public

  end;

var
  frmMain: TfrmMain;

implementation

{$R *.frm}

{ TfrmMain }

procedure TfrmMain.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState
  );
begin
  if Key = vk_Escape then
     begin
     Close;
     end;
end;

procedure TfrmMain.edtInputKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState
  );
var aFileName : String;
    aTextFile : Text;
    aProcess  : TProcess;
begin
  if Key = vk_Return then
     begin
     aFileName := FormatDateTime('yyyymmddhhnnss', Now);
     AssignFile(aTextFile, aFileName);
     ReWrite(aTextFile);
     WriteLn(aTextFile, edtInput.Text);
     CloseFile(aTextFile);
     try
        aProcess := TProcess.Create(nil);
        {$IFDEF Windows}
        aProcess.Executable := 'qrcreate.exe';
        {$ENDIF}

        {$IFDEF Linux}
        aProcess.Executable := 'qrcreate';
        {$ENDIF}

        aProcess.Parameters.Add(aFileName);
        aProcess.Execute;
     finally
        aProcess.Free;
        end;
     end;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin

end;

end.

