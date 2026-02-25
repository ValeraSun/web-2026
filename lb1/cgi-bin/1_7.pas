PROGRAM WorkWithQueryString(INPUT, OUTPUT);
USES
  DOS;
  
FUNCTION GetQueryStringParameter(Key: STRING): STRING;
VAR
  QueryString: STRING;
  Index, Count: INTEGER;
BEGIN
  QueryString := GetEnv('QUERY_STRING') + '&';
  Index := Pos(Key + '=', QueryString);
  IF Index <> 0
  THEN
    BEGIN
      Index := Index + Length(Key) + 1;
      Count := 0;
      WHILE QueryString[Index + Count] <> '&'
      DO
        Count := Count + 1;
      Exit(Copy(QueryString, Index, Count))
    END
  ELSE
    Exit('Not found')
END;

BEGIN
  WRITELN('Content-Type: text/plain');
  WRITELN;
  WRITELN('First Name: ', GetQueryStringParameter('first_name'));
  WRITELN('Last Name: ', GetQueryStringParameter('last_name'));
  WRITELN('Age: ', GetQueryStringParameter('age'))
END.