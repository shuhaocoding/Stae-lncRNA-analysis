library(ggplot2)
library(readxl)
library(RColorBrewer)
setwd("~/Desktop")

# data input
df <- read_excel("staeelavRNAi aging.xlsx")
yname = "Survival"
stp = 20
ylimit = 100
myfills <- c("#636363", "#006d2c")
mycols <- c("#636363", "#006d2c")

# change legend key appearance
draw_key_polygon3 <- function(data, params, size) {
  lwd <- min(data$size, min(size) / 4)
  
  grid::rectGrob(
    width = grid::unit(0.67, "npc"),
    height = grid::unit(0.67, "npc"),
    gp = grid::gpar(
      col = data$colour,
      fill = alpha(data$fill, data$alpha),
      lty = data$linetype,
      lwd = lwd * .pt,
      linejoin = "mitre"
    ))
}
GeomCol$draw_key = draw_key_polygon3

bardot <- function(df, yname, stp, ylimit, xlimit, xlabel, myfills, mycols) {
  p <- ggplot() + 
    geom_line(data=df, aes_string(y=names(df)[3], x=names(df)[1], colour = names(df)[2]), size= .5 ) + 
    geom_point(data=df, aes_string(y=names(df)[3], x=names(df)[1], colour = names(df)[2], fill = names(df)[2]), shape = 21, size=3.5, stroke = 0) +
    geom_errorbar(data=df, aes_string(x=names(df)[1], ymin=names(df)[4], ymax=names(df)[5], colour=names(df)[2]), width=1, size=.4) +
    scale_fill_manual(values = myfills) +
    scale_colour_manual(values = mycols) +
    scale_y_continuous(name=yname, limits=c(0, ylimit), breaks=seq(0,ylimit,stp), expand=expansion(mult = c(0, .03))) + 
    scale_x_continuous(name=yname, limits=c(0, 60), breaks=seq(0,60,20), expand=expansion(mult = c(0, .03))) + 
    theme_classic() +
    theme(aspect.ratio=.75,
          panel.border = element_blank(), axis.line = element_line(colour = "black", size = 1, lineend = "square"),
          axis.ticks = element_line(colour = "black", size = 1), axis.ticks.length = unit(0.3,"cm"),
          axis.text.x = element_text(hjust = .5, vjust = .6, angle = 45, color = "black", size = 30), 
          axis.text.y = element_text(color = "black", size = 30), 
          axis.title.x = element_blank(),
          axis.title.y = element_text(color = "black", size = 30, margin = margin(t = 0, r = 10, b = 0, l = 0)),
          legend.title = element_blank(),
          legend.position = c(.9,.95),
          legend.key.size = unit(.85, "cm"),
          legend.text = element_text(color = "black", size = 30))
  ggsave(p, file="test.pdf", width=20, height= 14, units="cm") 
  p}

bardot(df, yname, stp, ylimit, xlimit, xlabel, myfills, mycols)