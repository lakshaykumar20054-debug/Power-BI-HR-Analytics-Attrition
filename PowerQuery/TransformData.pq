// Query name: Employees
// Before applying: replace the path below with the full path to the benchmark CSV.
// Source dataset: data/WA_Fn-UseC_-HR-Employee-Attrition.csv (1,470 rows, 35 columns).

let
    FilePath = "C:\\REPLACE\\WITH\\YOUR\\PROJECT\\PATH\\data\\WA_Fn-UseC_-HR-Employee-Attrition.csv",
    Source = Csv.Document(
        File.Contents(FilePath),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    TypedColumns = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Age", Int64.Type},
            {"Attrition", type text},
            {"BusinessTravel", type text},
            {"DailyRate", Int64.Type},
            {"Department", type text},
            {"DistanceFromHome", Int64.Type},
            {"Education", Int64.Type},
            {"EducationField", type text},
            {"EmployeeCount", Int64.Type},
            {"EmployeeNumber", Int64.Type},
            {"EnvironmentSatisfaction", Int64.Type},
            {"Gender", type text},
            {"HourlyRate", Int64.Type},
            {"JobInvolvement", Int64.Type},
            {"JobLevel", Int64.Type},
            {"JobRole", type text},
            {"JobSatisfaction", Int64.Type},
            {"MaritalStatus", type text},
            {"MonthlyIncome", Int64.Type},
            {"MonthlyRate", Int64.Type},
            {"NumCompaniesWorked", Int64.Type},
            {"Over18", type text},
            {"OverTime", type text},
            {"PercentSalaryHike", Int64.Type},
            {"PerformanceRating", Int64.Type},
            {"RelationshipSatisfaction", Int64.Type},
            {"StandardHours", Int64.Type},
            {"StockOptionLevel", Int64.Type},
            {"TotalWorkingYears", Int64.Type},
            {"TrainingTimesLastYear", Int64.Type},
            {"WorkLifeBalance", Int64.Type},
            {"YearsAtCompany", Int64.Type},
            {"YearsInCurrentRole", Int64.Type},
            {"YearsSinceLastPromotion", Int64.Type},
            {"YearsWithCurrManager", Int64.Type}
        }
    ),
    TextColumns = {
        "Attrition", "BusinessTravel", "Department", "EducationField",
        "Gender", "JobRole", "MaritalStatus", "Over18", "OverTime"
    },
    TrimmedText = Table.TransformColumns(
        TypedColumns,
        List.Transform(TextColumns, each {_, Text.Trim, type text})
    ),
    CheckedEmployeeID = Table.SelectRows(
        TrimmedText,
        each [EmployeeNumber] <> null
    )
in
    CheckedEmployeeID
