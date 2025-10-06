file.choose()
youtube <- read.csv("C:\\Users\\USUARIO\\Downloads\\archive\\youtube-top-100-songs-2025.csv")
#Aca se hara la visualización
View(youtube)
#aca se instalara penguin data set
> install.packages("palmerpenguins")
install.packages("palmerpenguins")
library("palmerpenguins")
summary(penguins)
View(penguins)
raw (youtube)
View(youtube_raw)
#instalacion de tidyverse
install.packages("tidyverse")
library(tidyverse)
#instalar packetes de millones
install.packages
library(scales)
library(dplyr)
library(ggplot2)
library(scales)
install.packages("showtext")
library(showtext)
top_chanel <- youtube %>% 
  arrange(desc(channel_follower_count)) %>% 
  slice_head(n = 10) #top 10
ggplot (data=top_chanel, aes(x=channel, 
                             y=channel_follower_count
                             ,colour = factor(channel)))+
  geom_point(size = 4)+
  scale_color_manual(values = rainbow(10))+ 
  scale_y_continuous(labels = label_number(scale = 1e-6, suffix = "M"))+
  labs(title = "Mejores canales de Youtube",x="Canales",
       y="Seguidores",colour="Youtubers")+
  theme(plot.title = element_text(hjust=0.5))
view(top_chanel)

#Peores 5 canales de youtube
worst_chanel <- youtube %>% 
  arrange(channel_follower_count) %>% 
  slice_head(n=6)
ggplot(data = worst_chanel, aes(x=channel,y=channel_follower_count,colour = factor(channel)))+geom_point(size=5)+
  labs(title = "Canales impopulares", x="canales",y="seguidores",colour="youtubers")+
  theme(plot.title = element_text(hjust = 0.45))+
  scale_x_discrete(expand = expansion(add = 0.1))
#La duracion de los canales en un rango de 5 mejores
Duracion<-youtube %>% 
  arrange(duration) %>% 
  slice_max(duration,n=4
          )
view(Duracion)

Duracion$channel <- as.character(Duracion$channel)     # paso 1
Duracion$channel[is.na(Duracion$channel)] <- "Kendrick" # paso 2
Duracion$channel <- factor(Duracion$channel,           # paso 3
                           levels = c("Kendrick","keinemusik",
                                      "The Weeknd","Billie Eilish"))

ggplot(data=Duracion, aes(x=channel, y=duration,colour = factor(channel)))+
  geom_point(size=7)+
  labs(title="Duracion de las canciones", x="canales", y="tiempo",colour="Youtubers")+
  theme(plot.title = element_text(hjust = 0.5))+
  scale_x_discrete(expand = expansion(add=0.11))  
#lo mismo pero en barra

ggplot(Duracion, aes(x = channel, y = duration, fill=channel))+ 
         scale_fill_manual(values = c(
           "Kendrick"      = "red",
           "keinemusik"    = "yellow",
           "The Weeknd"    = "green",
           "Billie Eilish" = "blue"))+ geom_bar(stat = "identity")

#lo mismo con punto pero otro tema

ggplot(Duracion, aes(x = channel, y = duration, fill=channel))+ 
  scale_fill_manual(values = rainbow(16))+ geom_bar(stat = "identity")

#MEJORES 5 CANCIONES CON MAYORES VISTAS
mayor_vistas <- youtube %>%
  arrange(view_count) %>% #ordenara de forma ascendente
  slice_max(view_count,n = 5) #mejores 5
library(ggplot2)
ggplot(data=mayor_vistas, aes(x=channel, y=view_count, fill=channel))+
  geom_bar(stat = "Identity")+
  scale_y_continuous(labels = label_number(scale = 1e-5, suffix = "M"))+
 scale_fill_manual(values =rainbow (10))+
labs(title = "Mejor visualización",x="canales",y="Visualización",fill="
     Artista")+
  theme(plot.title = element_text(hjust = 0.5))+
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
## Las 5 canciones con poca visualizacipn
menor_vistas <- youtube %>% 
  arrange(view_count) %>% #las canciones con pocas view
  slice_min(view_count,n=5
            )
ggplot(data = menor_vistas, aes(x=channel, y=view_count, fill=channel))+#orden de la data
  geom_bar(stat = "identity")+
  labs(title="Canciones impopulares",x="cantante", y="Visualizaciones", fill="cantantes")+
  theme(plot.title = element_text(hjust=0.5))+
  theme(axis.text.x = element_text(angle = 35
                                    , hjust=1))
#Diferencia grafica entre la mejor y la peor cancion


differencia<-youtube %>% 
  slice_min(order_by = view_count, n=1) 

 mejor_cancion <- youtube %>% 
              arrange(view_count) %>% 
              slice_max(order_by = view_count, n=1)
mejor_peor <- bind_rows(differencia, mejor_cancion)
view(mejor_peor)                   
ggplot(data=mejor_peor,aes(x=channel,y=view_count, fill=channel))+
  geom_bar(stat="identity")+
  scale_y_continuous(labels = label_number
                     (number=1e-6,suffix="M"))+labs(title="Diferencia entre mejor y peor canción",
                     x="Cantante", y="Visualizaciones",fill="Canales")+
  theme(plot.title=element_text(hjust = 0.7, margin = margin(b=15),size = 12))+
  theme(axis.text.x = element_text(hjust = 0.4, margin = margin(b=15),
                                   size = 11))+
  scale_fill_manual(values = rainbow(10)
                    )
##PROMEDIO DE CANCIONES DE LAS 2 MEJORES

PROMEDIO_MEJOR_CANCION<-youtube %>% 
  group_by(channel) %>% 
  summarise(promedio_view = mean(view_count, na.rm = TRUE)) %>% 
  slice_max(order_by = promedio_view, n=1)
View (PROMEDIO_MEJOR_CANCION)

PROMEDIO_MEJOR_CANCION$channel<-as.character(PROMEDIO_MEJOR_CANCION$channel)
PROMEDIO_MEJOR_CANCION$channel[is.na(PROMEDIO_MEJOR_CANCION$channel)] <- "Rose"

view (PROMEDIO_MEJOR_CANCION)

Quinta_mejor_cancion<-youtube %>%
  group_by(channel) %>% 
  summarise(promedio_view = mean(view_count, na.rm = TRUE)) %>% 
  slice(5)
view(Quinta_mejor_cancion)
  ## peor cancion promedio
names(youtube)
Peor_cancion <- youtube %>% 
  group_by(channel) %>%  
  summarise(promedio_view = mean (view_count, na.rm = TRUE)) %>% 
  slice_min(order_by = promedio_view, n = 1) 
View(Peor_cancion)
  
 comparación <- bind_rows(PROMEDIO_MEJOR_CANCION,Peor_cancion, Quinta_mejor_cancion)
 View (comparación)
 colnames(comparación)
##graficamos
ggplot(data = comparación,
       aes(x=channel, y=promedio_view, colour=channel))+
  geom_point(size = 3)+ scale_fill_manual(
    values = rainbow(10))+
  labs(title= "Mejor , quinta y peor canción",
       x = "Canal", y="Vizualización", Colour ="Canal")+
  theme(plot.title = element_text(hjust=0.5, 
                                  size=11,margin = margin(b=15)))+
  theme (axis.text.x = element_text(angle= 45,
                                    hjust = 1,size = 8))+
  theme(axis.title.y = element_text(size=9))+
  theme(axis.text.y = element_text(size=8))+
  scale_y_continuous(labels = label_number
                     (scale = 1e-6, suffix = "M", size=10))+
  theme(legend.text = element_text
        (size = 8),legend.title = element_text(size = 9))

###veamos las mejores string de youtube x canal
mejor_string <- youtube %>% 
  arrange (duration_string) %>% 
  slice_max(order_by = duration_string, n = 6)
#veamos las meejores string de youtube pero solo por canal
the_best_string <- youtube %>% 
  arrange(duration_string) %>% 
  slice_max(order_by = channel_follower_count, n = 6)
view(the_best_string)
### graficamos 
the_best <- bind_rows(mejor_string, the_best_string)
ggplot(data = the_best, aes(x = channel, y =duration_string,
                            fill = channel))+
  geom_bar(stat = "identity")+
  labs(title = "MAYOR DURACIÓ DE LA CANCIÓN",
       x = "ARTISTAS",
       y = "MINUTOS",
       fill = "ARTISTAS")+
  theme(axis.text.x = element_text(hjust=0.5, size = 7,
                                   angle = 35))+
  theme (plot.title = element_text(hjust = 0.5,
                                   size = 8,
                                   face = "bold"))+
  theme (axis.title.y = element_text(hjust=0.5,
                                     size = 8,
                                     face="bold"))+
  theme (axis.title.x.bottom = element_text (hjust=0.5,
                                             size = 8,
                                             face ="bold"))+
  theme(axis.title.x = element_text(hjust=0.5,
                                    size = 10))+
  theme(legend.title = element_text (hjust = 0.5,
                                     size = 10,
                                     face ="bold",
                                     margin = 
                                       margin(t = 9, b = 7)))+
  guides(fill = guide_legend(keywidth = 1, keyheight = 1))
                                   
                                    
                                    


         