library(shiny)

fluidPage(
  titlePanel("ExamPAData Explorer: Predictive Analytics Tool"),

  sidebarLayout(
    sidebarPanel(
      selectInput("dataset", "Choose a dataset:",
                  choices = c("customer_phone_calls", "patient_length_of_stay", "patient_num_labs",
                              "actuary_salaries", "june_pa", "customer_value", "exam_pa_titanic",
                              "apartment_apps", "health_insurance", "student_success",
                              "readmission", "auto_claim", "boston", "bank_loans")),
      selectInput("predictors", "Choose predictors:",
                  choices = NULL, multiple = TRUE),
      actionButton("trainModel", "Train H2O AutoML")
    ),

    mainPanel(
      uiOutput("targetInfo"),
      h4("Data preview"),
      tableOutput("dataPreview"),
      h4("Data summary"),
      verbatimTextOutput("dataSummary"),
      h4("Baseline benchmark"),
      verbatimTextOutput("baselineMetric"),
      h4("Training log"),
      verbatimTextOutput("trainLog"),
      h4("Model performance"),
      verbatimTextOutput("perfMetrics")
    )
  )
)
