library(shiny)

dataset_choices <- c(
  "Customer phone calls"   = "customer_phone_calls",
  "Patient length of stay" = "patient_length_of_stay",
  "Patient number of labs" = "patient_num_labs",
  "Actuary salaries"       = "actuary_salaries",
  "June PA"                = "june_pa",
  "Customer value"         = "customer_value",
  "Titanic"                = "exam_pa_titanic",
  "Apartment apps"         = "apartment_apps",
  "Health insurance"       = "health_insurance",
  "Student success"        = "student_success",
  "Readmission"            = "readmission",
  "Auto claim"             = "auto_claim",
  "Boston housing"         = "boston",
  "Bank loans"             = "bank_loans"
)

fluidPage(
  titlePanel("ExamPAData Explorer"),
  p("Explore an Exam PA dataset, check a simple baseline, then train a model with H2O AutoML."),

  sidebarLayout(
    sidebarPanel(
      width = 3,
      h4("1. Data"),
      selectInput("dataset", "Dataset", choices = dataset_choices),
      uiOutput("targetInfo"),
      hr(),
      h4("2. Model"),
      selectInput("predictors", "Predictors",
                  choices = NULL, multiple = TRUE),
      helpText("All columns except the target are selected by default. Remove any you want to exclude."),
      actionButton("trainModel", "Train H2O AutoML", class = "btn-primary"),
      helpText("Training can take a few minutes. Requires Java and the h2o package.")
    ),

    mainPanel(
      width = 9,
      tabsetPanel(
        type = "tabs",
        tabPanel("Data",
                 h4("Preview (first 10 rows)"),
                 div(style = "overflow-x: auto;", tableOutput("dataPreview")),
                 h4("Summary"),
                 verbatimTextOutput("dataSummary")),
        tabPanel("Baseline",
                 h4("Benchmark to beat"),
                 p("Majority-class accuracy for classification, or RMSE of predicting the mean for regression."),
                 verbatimTextOutput("baselineMetric")),
        tabPanel("Model",
                 h4("Performance"),
                 verbatimTextOutput("perfMetrics"),
                 h4("Training log"),
                 verbatimTextOutput("trainLog"))
      )
    )
  )
)
