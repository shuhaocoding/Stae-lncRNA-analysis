library(ggplot2)
library(readxl)
library(RColorBrewer)
setwd("~/Desktop")

# data input
df <- read_excel("copiaFL.xlsx")
yname = "Relative expression"
xname = "Act D treatment"
stp = .5
ylimit = 2
myfills <- c("#252525", "#cb181d")
mycols <- c("#252525", "#cb181d")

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

bardot <- function(df, xname, yname, stp, ylimit, myfills, mycols) {
  p <- ggplot() + 
    geom_line(data=df, aes_string(y=names(df)[3], x=names(df)[1], colour = names(df)[2]), size= .75 ) + 
    geom_point(data=df, aes_string(y=names(df)[3], x=names(df)[1], colour = names(df)[2], fill = names(df)[2]), shape = 21, size=5, stroke = 0) +
    scale_fill_manual(values = myfills) +
    scale_colour_manual(values = mycols) +
    scale_y_continuous(name=yname, limits=c(0, ylimit), breaks=seq(0,ylimit,stp), expand=expansion(mult = c(0, 0))) + 
    scale_x_continuous(name=xname, limits = c(0, 4), breaks=seq(0,4,2), expand=expansion(mult = c(0.1, 0.1))) +
    theme_classic() +
    theme(aspect.ratio=1.3,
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
  ggsave(p, file="test.pdf", width=9, height= 12, units="cm") 
  p}

bardot(df, xname, yname, stp, ylimit, myfills, mycols)