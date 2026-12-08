let
    Source = Csv.Document(File.Contents("C:\Users\Hp\OneDrive\Desktop\Europe Sales Records-selected-columns.csv"),[Delimiter=",", Columns=10, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Region", type text}, {"Country", type text}, {"Item Type", type text}, {"Sales Channel", type text}, {"Order Priority", type text}, {"Order Date", type date}, {"Order ID", Int64.Type}, {"Ship Date", type date}, {"Units Sold", Int64.Type}, {"Unit Price", type number}}),
    #"Filtered Rows" = Table.SelectRows(#"Changed Type", each true),
    #"Changed Type1" = Table.TransformColumnTypes(#"Filtered Rows",{{"Units Sold", type number}, {"Unit Price", type number}, {"Order Date", type date}, {"Ship Date", type date}}),
    #"Inserted Multiplication" = Table.AddColumn(#"Changed Type1", "Multiplication", each [Units Sold] * [Unit Price], type number),
    #"Renamed Columns" = Table.RenameColumns(#"Inserted Multiplication",{{"Multiplication", "Total Revenue"}}),
    #"Changed Type2" = Table.TransformColumnTypes(#"Renamed Columns",{{"Order Date", type date}, {"Ship Date", type date}}),
    #"Inserted Date Subtraction" = Table.AddColumn(#"Changed Type2", "Subtraction", each Duration.Days([Ship Date] - [Order Date]), Int64.Type),
    #"Renamed Columns1" = Table.RenameColumns(#"Inserted Date Subtraction",{{"Subtraction", "Lead_Time_Days"}}),
    #"Changed Type3" = Table.TransformColumnTypes(#"Renamed Columns1",{{"Lead_Time_Days", Int64.Type}}),
    #"Added Conditional Column" = Table.AddColumn(#"Changed Type3", "Order Priority Label", each if [Order Priority] = "C" then "Critical" else if [Order Priority] = "H" then "High" else if [Order Priority] = "M" then "Medium" else "Low"),
    #"Changed Type4" = Table.TransformColumnTypes(#"Added Conditional Column",{{"Order Priority Label", type text}}),
    #"Renamed Columns2" = Table.RenameColumns(#"Changed Type4",{{"Lead_Time_Days", "Lead Time Days"}}),
    #"Changed Type5" = Table.TransformColumnTypes(#"Renamed Columns2",{{"Unit Price", Currency.Type}, {"Total Revenue", Currency.Type}})
in
    #"Changed Type5"
