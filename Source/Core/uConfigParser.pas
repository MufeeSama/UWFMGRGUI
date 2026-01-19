unit uConfigParser;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, Vcl.ComCtrls, Vcl.Graphics,
  System.RegularExpressions;

type
  TConfigParser = class
  public
    class procedure SplitOutput(const FullText: string; out Current, Next: string);
    class procedure HighlightText(RichEdit: TRichEdit);
  end;

implementation

{ TConfigParser }

class procedure TConfigParser.SplitOutput(const FullText: string; out Current, Next: string);
var
  Lines: TStringList;
  i: Integer;
  SplitIndex: Integer;
begin
  Current := '';
  Next := '';
  Lines := TStringList.Create;
  try
    Lines.Text := TRegEx.Replace(FullText, '^.*' + TRegEx.Escape('统一写入筛选器配置实用工具版本') + '.*$' + sLineBreak, '', [roMultiLine]);
    Lines.Text := TRegEx.Replace(Lines.Text, '^.*' + TRegEx.Escape('版权所有 (c) Microsoft Corporatio') + '.*$' + sLineBreak, '', [roMultiLine]);
    SplitIndex := -1;

    // Try to find common separators
    for i := 0 to Lines.Count - 1 do
    begin
      if (Pos('Next Session Settings', Lines[i]) > 0) or (Pos('下次会话', Lines[i]) > 0) or (Pos('Next Session', Lines[i]) > 0) then
      begin
        SplitIndex := i;
        Break;
      end;
    end;

    if SplitIndex >= 0 then
    begin
      for i := 0 to SplitIndex - 1 do
        Current := Current + Lines[i] + sLineBreak;

      for i := SplitIndex to Lines.Count - 1 do
        Next := Next + Lines[i] + sLineBreak;
    end
    else
    begin
      // Fallback: If no separator found, put everything in Current
      // Or maybe duplicate it? Let's put in Current for now.
      Current := FullText;
      Next := '未检测到下一次会话设置信息。';
    end;
  finally
    Lines.Free;
  end;
end;

class procedure TConfigParser.HighlightText(RichEdit: TRichEdit);
var
  Keywords: array of string;
  i, FoundAt: Integer;
begin
  Keywords := ['ON', 'OFF', 'Enabled', 'Disabled', 'RAM', 'Disk', '开启', '关闭', '启用', '禁用', 'N/A', 'Un-protected', '受保护'];

  RichEdit.Lines.BeginUpdate;
  try
    // Reset attributes
    RichEdit.SelectAll;
    RichEdit.SelAttributes.Color := clWindowText;
    RichEdit.SelAttributes.Style := [];

    for i := Low(Keywords) to High(Keywords) do
    begin
      FoundAt := 0;
      while True do
      begin
        FoundAt := RichEdit.FindText(Keywords[i], FoundAt, Length(RichEdit.Text), [stWholeWord]);
        if FoundAt < 0 then
          Break;

        RichEdit.SelStart := FoundAt;
        RichEdit.SelLength := Length(Keywords[i]);
        RichEdit.SelAttributes.Color := clBlue;
        RichEdit.SelAttributes.Style := [fsBold];

        Inc(FoundAt, Length(Keywords[i]));
      end;
    end;

    // Highlight numbers
    // This is a bit simplistic, but works for basic config values
    // ... (omitted for simplicity/performance, can add regex if needed)

    RichEdit.SelStart := 0;
    RichEdit.SelLength := 0;
  finally
    RichEdit.Lines.EndUpdate;
  end;
end;

end.

