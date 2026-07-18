library(ggplot2)
library(readxl)
library(RColorBrewer)
setwd("~/Desktop")

# bar blot with legend
# data input
df <- read_excel("Stae_ActD_BWM_st_2.xlsx")
df[[3]] <- as.numeric(df[[3]])
df$Sample <- factor(df$Sample, levels = c("Control", "Stae KO"))
yname = "Relative RNA level"
xname = "ActD treatment"
stp = 2
y_uplimit = stp*ceiling(max(df[3])/stp)
# y_uplimit = 2.5
y_lowlimit = stp*floor(min(df[3])/stp)
y_lowlimit = 0
myfills <- c("#252525", "#cb181d")
mycols <- c("#252525", "#cb181d")
set.seed(29)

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

bardot <- function(df, xname, yname, stp, y_lowlimit, y_uplimit, myfills, mycols) {
  p <- ggplot() + 
    geom_line(data=df, aes(y=!!sym(names(df)[3]), x=!!sym(names(df)[1]), colour=!!sym(names(df)[2])), linewidth= .75 ) + 
    geom_errorbar(data=df, aes(!!sym(x=names(df)[1]), ymin=!!sym(names(df)[4]), ymax=!!sym(names(df)[5]), colour=!!sym(names(df)[2])), width=.2, linewidth= 1) +
    geom_point(data=df, aes(y=!!sym(names(df)[3]), x=!!sym(names(df)[1]), colour=!!sym(names(df)[2]), fill = !!sym(names(df)[2])), shape = 21, size=4, stroke = 0) +
    scale_fill_manual(values = myfills) +
    scale_colour_manual(values = mycols) +
    scale_y_continuous(name=yname, limits=c(y_lowlimit, y_uplimit), breaks=seq(y_lowlimit,y_uplimit,stp), expand=expansion(mult = c(0, 0))) + 
    scale_x_continuous(name=xname, limits = c(-0.3, 8.3), breaks=seq(0,8,2)) +
    theme_classic() +
    theme(aspect.ratio=0.7,
          panel.border = element_blank(), axis.line = element_line(colour = "black", linewidth = 1, lineend = "square"),
          axis.ticks = element_line(colour = "black", linewidth = 1), axis.ticks.length = unit(0.3,"cm"),
          axis.text.x = element_text(hjust = .5, vjust = .6, angle = 0, color = "black", size = 30), 
          axis.text.y = element_text(color = "black", size = 30), 
          axis.title.x = element_text(color = "black", size = 30, margin = margin(t = 10, r = 0, b = 0, l = 0)),
          axis.title.y = element_text(color = "black", size = 30, margin = margin(t = 0, r = 10, b = 0, l = 0)),
          legend.title = element_blank(),
          legend.position = c(.9,.95),
          legend.key.size = unit(.85, "cm"),
          legend.text = element_text(color = "black", size = 30))
  ggsave(p, file="test.pdf", width=20, height= 12, units="cm") 
  p}

bardot(df, xname, yname, stp, y_lowlimit, y_uplimit, myfills, mycols)