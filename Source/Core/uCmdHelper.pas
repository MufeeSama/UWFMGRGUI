unit uCmdHelper;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, Winapi.Windows;

type
  TCmdDoc = record
    Cmd: string;
    Description: string;
    Details: string;
  end;

  TCmdHelper = class
  private
    class var FCmdDocs: TDictionary<string, TCmdDoc>;
    class constructor Create;
    class destructor Destroy;
    class procedure ParseDocs;
  public
    class function GetCmdDoc(const Cmd: string): TCmdDoc;
    class function FormatDocForDisplay(const Doc: TCmdDoc): string;
  end;

implementation

{ TCmdHelper }

class constructor TCmdHelper.Create;
begin
  FCmdDocs := TDictionary<string, TCmdDoc>.Create;
  ParseDocs;
end;

class destructor TCmdHelper.Destroy;
begin
  FCmdDocs.Free;
end;

class procedure TCmdHelper.ParseDocs;
var
  DocPath: string;
  Lines: TStringList;
  i: Integer;
  Cmd, Desc: string;
  InDetails: Boolean;
  DetailLines: TStringList;
  ResStream: TResourceStream;
begin
  Lines := TStringList.Create;
  DetailLines := TStringList.Create;
  try
    try
      ResStream := TResourceStream.Create(HInstance, 'DOC_USAGE', RT_RCDATA);
      try
        Lines.LoadFromStream(ResStream, TEncoding.UTF8); // Assuming UTF-8, fallback to ANSI if needed
      finally
        ResStream.Free;
      end;
    except
      // Resource not found, try file fallback
      DocPath := ExtractFilePath(ParamStr(0)) + '..\Docs\UWFMGR工具使用文档.md';
      if not FileExists(DocPath) then
        DocPath := 'd:\Code\UWFMGR\UWFMGR工具使用文档.md';
        
      if FileExists(DocPath) then
        Lines.LoadFromFile(DocPath, TEncoding.UTF8); // Use UTF8 for MD
    end;
    
    if Lines.Count = 0 then Exit;
    
    // Simple parsing state machine
    Cmd := '';
    InDetails := False;
    
    for i := 0 to Lines.Count - 1 do
    begin
      var Line := Trim(Lines[i]);
      
      // Check for command section header like "#### 3.1.1 filter enable"
      if Line.StartsWith('#### ') then
      begin
        // Save previous command if exists
        if (Cmd <> '') and (DetailLines.Count > 0) then
        begin
          var Doc: TCmdDoc;
          Doc.Cmd := Cmd;
          Doc.Description := Desc;
          Doc.Details := DetailLines.Text;
          if not FCmdDocs.ContainsKey(Cmd) then
            FCmdDocs.Add(Cmd, Doc);
        end;

        // Start new command
        var Parts := Line.Split([' '], TStringSplitOptions.ExcludeEmpty);
        if Length(Parts) >= 3 then
        begin
          // Extract command from header (e.g., "filter enable")
          // Parts[0] is "####", Parts[1] is "3.1.1", Parts[2..] is command
          if Length(Parts) = 3 then
             Cmd := Parts[2]
          else if Length(Parts) >= 4 then
             Cmd := Parts[2] + ' ' + Parts[3];
             
          // Special handling for commands with arguments in header if any
          // But based on doc structure, headers are clean commands usually
          
          DetailLines.Clear;
          InDetails := True;
        end;
        Continue;
      end;

      if InDetails and (Cmd <> '') then
      begin
        // Stop capturing details when hitting next section or usage example
        if Line.StartsWith('**使用示例**') or Line.StartsWith('### ') then
        begin
          InDetails := False;
          Continue;
        end;
        
        // Capture Description
        if Line.StartsWith('**功能描述**：') then
        begin
          Desc := Line.Substring(Length('**功能描述**：'));
        end;

        // Capture Details content (between **功能详解** and next section)
        if Line.StartsWith('**功能详解**：') then
        begin
          var DetailText := Line.Substring(Length('**功能详解**：'));
          DetailLines.Add(DetailText);
          // Continue adding subsequent lines until empty line or next bold header
        end
        else if (DetailLines.Count > 0) and (Line <> '') and not Line.StartsWith('**') then
        begin
          DetailLines.Add(Line);
        end;
      end;
    end;

    // Add last command
    if (Cmd <> '') and (DetailLines.Count > 0) then
    begin
      var Doc: TCmdDoc;
      Doc.Cmd := Cmd;
      Doc.Description := Desc;
      Doc.Details := DetailLines.Text;
      if not FCmdDocs.ContainsKey(Cmd) then
        FCmdDocs.Add(Cmd, Doc);
    end;

  finally
    Lines.Free;
    DetailLines.Free;
  end;
end;

class function TCmdHelper.GetCmdDoc(const Cmd: string): TCmdDoc;
begin
  if not FCmdDocs.TryGetValue(Cmd, Result) then
  begin
    Result.Cmd := Cmd;
    Result.Description := '暂无说明';
    Result.Details := '';
  end;
end;

class function TCmdHelper.FormatDocForDisplay(const Doc: TCmdDoc): string;
begin
  Result := Format('命令: %s' + sLineBreak + sLineBreak +
                   '功能描述: %s' + sLineBreak + sLineBreak +
                   '详细说明:' + sLineBreak + '%s',
                   [Doc.Cmd, Doc.Description, Doc.Details]);
end;

end.
