unit unit2;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ubarcodes,
  Windows, fpimage, fpWriteGIF;

type

  { TMyGifImage }

  TMyGifImage = class(TGifImage)
  protected
    class function GetWriterClass: TFPCustomImageWriterClass; override;
  end;

  { TfrmQRcode }

  TfrmQRcode = class(TForm)
    aQRcode: TBarcodeQR;
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormResize(Sender: TObject);
  private
    aFileName : String;
  public

  end;

var
  frmQRcode: TfrmQRcode;

implementation

{$R *.frm}

{ TMyGifImage }

class function TMyGifImage.GetWriterClass: TFPCustomImageWriterClass;
begin
  Result := TFPWriterGIF;
end;

{ TfrmQRcode }

procedure TfrmQRcode.FormCreate(Sender: TObject);
var aTextFile : Text;
    aQRtext   : String;
begin
  aFileName := ParamStr(1);
  AssignFile(aTextFile, aFileName);
  Reset(aTextFile);
  ReadLn(aTextFile, aQRText);
  aQRcode.Text := aQRtext;
  aQRcode.Top := 0;
  aQRCode.Height := frmQRcode.Height;
  aQRcode.Left := 0;
  aQRcode.Width := frmQRcode.Width;
end;

procedure TfrmQRcode.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Escape then
     begin
     aQRCode.SaveToFile(aFileName + '.GIF', TMyGIFImage);
     Close;
     end;
end;

procedure TfrmQRcode.FormResize(Sender: TObject);
begin
  aQRCode.Height := frmQRcode.Height;
  aQRcode.Width := frmQRcode.Width;
end;

end.

