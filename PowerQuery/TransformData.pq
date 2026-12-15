// IBM HR Analytics CSV. Run python prepare_data.py first.
// Replace the local file path with the path on your computer.
let
    Source = Csv.Document(
        File.Contents("C:\\REPLACE\\WITH\\REPOSITORY\\data\\WA_Fn-UseC_-HR-Employee-Attrition.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers, {
        {"Age", Int64.Type}, {"Attrition", type text}, {"Department", type text},
        {"EmployeeNumber", Int64.Type}, {"Gender", type text}, {"JobRole", type text},
        {"JobSatisfaction", Int64.Type}, {"MonthlyIncome", Int64.Type},
        {"OverTime", type text}, {"YearsAtCompany", Int64.Type}
    })
in
    Types
