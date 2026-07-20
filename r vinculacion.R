

gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
drive_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
nueva_hoja <- gs4_create("new")
print(nueva_hoja)
"inti" %in% rownames(installed.packages())
install.packages("googlesheets4")
install.packages("googledrive")
library(googlesheets4)
library(googledrive)
gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
drive_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
install.packages("inti")

library(inti)
getOption("browser")
gs4_auth(use_oob = TRUE)


rlang::last_trace()

rlang::last_trace(drop = FALSE)
rlang::is_interactive()
packageVersion("gargle")
"httpuv" %in% rownames(installed.packages())
Sys.getenv("RSTUDIO")
Sys.getenv("CI")
file.exists("~/.Rprofile")



library(googlesheets4)
gs4_auth()


options(gargle_verbosity = "debug")
gs4_auth()

library(httpuv)
s <- startServer("127.0.0.1", 8000, list(call = function(req) list(status = 200L, body = "ok")))
stopServer(s)





library(googlesheets4)
gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")

mi_hoja <- "https://docs.google.com/spreadsheets/d/1W4zALu1DZAXWnCqXnVf3U9wWT_x4ODq8saAM_m0RB8A/edit?gid=0#gid=0"
datos <- read_sheet(mi_hoja)
head(datos)


library(inti)

ls("package:inti")


tarpuy()




# 1. Configura la variable de entorno ANTES de todo
Sys.setenv(GOOGLE_APPLICATION_CREDENTIALS = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")

# 2. Carga las librerías
library(googlesheets4)
library(googledrive)
library(inti)

# 3. Autentica explícitamente primero (por si acaso)
gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
drive_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")

# 4. Ahora lanza Tarpuy
tarpuy()


archivo <- system.file("tarpuy", "server.R", package = "inti")
archivo
file.exists(archivo)



lineas <- readLines(archivo)
cat(lineas[145:165], sep = "\n")
lineas[152] <- '      gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")'
writeLines(lineas, archivo)

lineas_check <- readLines(archivo)
cat(lineas_check[145:165], sep = "\n")


file.copy(paste0(archivo, ".backup"), archivo, overwrite = TRUE)

lineas_check <- readLines(archivo)
cat(lineas_check[145:165], sep = "\n")


lineas <- readLines(archivo)
cat(lineas[148:165], sep = "\n")


lineas[150:165] <- c(
  '  observeEvent(input$create_sheet, {',
  '    ',
  '    if(Sys.getenv("SHINY_PORT") == "") {',
  '      ',
  '      gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")',
  '      ',
  '    } else {',
  '      ',
  '      gs4_auth(',
  '        scopes = "https://www.googleapis.com/auth/spreadsheets",',
  '        cache = FALSE,',
  '        use_oob = TRUE,',
  '        token = access_token()',
  '      )',
  '      ',
  '    }'
)

writeLines(lineas, archivo)
lineas_check <- readLines(archivo)
cat(lineas_check[145:170], sep = "\n")

library(googlesheets4)
library(googledrive)
gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
drive_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
library(inti)
tarpuy()
lineas <- readLines(archivo)
cat(lineas[110:130], sep = "\n")


lineas <- readLines(archivo)

lineas <- sub(
  'gs4_auth(TRUE)',
  'gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")',
  lineas,
  fixed = TRUE
)

writeLines(lineas, archivo)

lineas_check <- readLines(archivo)
cat(lineas_check[110:135], sep = "\n")
grep("gs4_auth(TRUE)", lineas_check, fixed = TRUE)



# Session > Restart R primero, luego:

library(googlesheets4)
library(googledrive)
gs4_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
drive_auth(path = "/Users/LILI/Desktop/EPG_LILI/Diseños_Experimentales/Diseños experimentales/acess.json")
library(inti)
tarpuy()

