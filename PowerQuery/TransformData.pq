// Power Query M — Power-BI-HR-Analytics-Attrition
// In Power BI Desktop: Home > New Source > Blank Query > Advanced Editor.
// Paste this script. It reads the public sample CSV from this repository.
// Refresh requires an internet connection and a public repository.

let
    Source = Csv.Document(
        Web.Contents("https://raw.githubusercontent.com/lakshaykumar20054-debug/Power-BI-HR-Analytics-Attrition/main/hr_employee_data.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TrimmedText = Table.TransformColumns(PromotedHeaders, {
        {"Department", Text.Trim, type text}, {"Gender", Text.Trim, type text},
        {"Job_Role", Text.Trim, type text}, {"Attrition", Text.Trim, type text}
    }),
    TypedColumns = Table.TransformColumnTypes(TrimmedText, {
        {"Employee_ID", type text}, {"Age", Int64.Type}, {"Years_At_Company", Int64.Type},
        {"Monthly_Income", Currency.Type}, {"Job_Satisfaction", Int64.Type}
    }),
    CleanRows = Table.SelectRows(TypedColumns, each [Employee_ID] <> null and [Employee_ID] <> "")
in
    CleanRows
