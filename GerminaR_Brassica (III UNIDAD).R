   
#title: "GerminaR_Brassica"
#author: "Lili_Barboza"
   

# configuración 
library(googlesheets4)

#. Reinstalar el paquete (importante)
remove.packages("GerminaR")
install.packages("GerminaR", dependencies = TRUE)

#. Cargar nuevamente
library(GerminaR)

#. Verificar que las funciones estén disponibles
ls("package:GerminaR")

# Desactivar autenticación (para hojas públicas)
gs4_deauth()

# Importar base de datos
url <- "https://docs.google.com/spreadsheets/d/1aHXZsUBbsVCRrH8GdbyP-ng_T_q6Yl_toypVy8EPrcQ/edit?usp=sharing"

datos <- read_sheet(url)

# Verificar
head(datos)

datos <- datos %>%
  mutate(
    plots = as.factor(plots),
    Tipo_de_extracción = as.factor(Tipo_de_extracción),
    Alga = as.factor(Alga) 
  ) %>%
  as.data.frame()
str(datos)

#Indce de germinación
gsm <- ger_summary(
  SeedN = "seeds",
  evalName = "D",
  data = datos,
  factors = c("Alga", "Tipo_de_extracción")
)
gsm %>% kable()

# procentaje de germinación
# analysis of variance

av <- aov(grp ~ Alga * Tipo_de_extracción, data = gsm)
summary(av)

# comparación de medias

mc_grp <- ger_testcomp(
  aov = av,
  comp = c("Alga", "Tipo_de_extracción"),
  type = "snk"
)

# Tabla de resultados

mc_grp$table %>%
  kable(caption = "Comparación de Medias - Porcentaje de Germinación")

# Grafico de barras para el porcentaje de germinación

grp <- mc_grp$table %>% 
  plot_smr(data = .
        , type = "bar"
        , x = "Alga"
        , y = "grp"
        , group = "Tipo_de_extracción"
        , ylimits = c(0, 120, 20)
        , ylab = "Germination ('%')"
        , xlab = "Alga"
        , glab = "Tipo_de_extracción (MPa)"
        , error = "ste"
        , sig = "sig"
        , color = T
  )
print(grp)
# Tiempo medio de germinación (MGT) 

# analysis of variance

av <- aov(mgt ~ Alga * Tipo_de_extracción, data = gsm)

# prueba de comparación de medias

mc_mgt <- ger_testcomp(aov = av
                       , comp = c("Alga", "Tipo_de_extracción")
                       , type = "snk")

# data result

mc_mgt$table %>% 
  kable(caption = "Tiempo medio de germinación comparado")

# Grafico de barras para el tiempo medio de germinación (MGT)

mgt <- mc_mgt$table %>% 
  plot_smr(data = .
        , type = "bar" 
        , x = "Alga"
        , y = "mgt"
        , group = "Tipo_de_extracción"
        , ylimits = c(0,7, 1)
        , ylab = " Tiempo medio de germinación (days)"
        , xlab = "Alga"
        , glab = "Tipo_de_extracción (MPa)"
        , sig = "sig"
        , error = "ste"
        , color = T
  )
mgt

# Germinación en el tiempo

git <- ger_intime(Factor = "Tipo_de_extracción"
                  , SeedN = "seeds"
                  , evalName = "D"
                  , method = "percentage"
                  , data = datos
)

# data result

git %>% 
  head(10) %>% 
  kable(caption = "Cumulative germination by nacl factor")

# Grafico de germinación en el tiempo por tipo de extracción

library(ggplot2)

git <- ger_intime(Factor = "Tipo_de_extracción"
                  , SeedN = "seeds"
                  , evalName = "D"
                  , method = "percentage"
                  , data = datos
) 

ggplot <- git %>% 
  fplot(data = .
        , type = "line"
        , x = "evaluation"
        , y = "mean"
        , group = "Tipo_de_extracción"
        , ylimits = c(0, 110, 10)
        , ylab = "Germination ('%')"
        , xlab = "Day"
        , glab = "Tipo_de_extracción"
        , color = T
  ) +
  scale_x_continuous(n.breaks = 10, limits = c(0, 10)) 

ggplot












