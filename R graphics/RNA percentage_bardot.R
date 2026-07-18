library(ggplot2)
library(readxl)
library(RColorBrewer)
library(ggbeeswarm)
library(ungeviz)
setwd("~/Desktop")

# dot plot
# data input
df <- read_excel("Stae_ActD_BWM_p.xlsx")
df[[2]] <- as.numeric(df[[2]])
yname = "Relative RNA level"
stp = 50
ylimit = 200
xlimit = c("Control", "Stae_KO")
xlabel = c("Control", "Stae_KO")
mycolors = c("#636363", "#006d2c") 
#c("#636363", "#006d2c")
#c("#bdbdbd", "#74c476")
#c("#969696", "#31a354")
SEM <- function(x){data.frame(y=mean(x),
                              ymin=mean(x)-sd(x)/sqrt(length(x)),
                              ymax=mean(x)+sd(x)/sqrt(length(x)))}
set.seed(65)

dot <- function(df, yname, stp, ylimit, xlimit, xlabel, SEM) {
  p <- ggplot(data = df, aes(y=!!sym(names(df)[2]), x=!!sym(names(df)[1]))) +
    stat_summary(fun = "mean", geom = "bar", width = .6, linewidth = 1, fill = "white", color = "black") +
    stat_summary(fun.data = SEM, geom="errorbar", width = .3, linewidth = 1) +
    geom_quasirandom(method = "tukeyDense", size = 3.4, width = .3, shape = 21, fill = "white", color = "black", stroke = .7) +
    scale_colour_manual(values = mycolors) +
    scale_y_continuous(name=yname, limits=c(0, ylimit), breaks=seq(0,ylimit,stp), expand=expansion(mult = c(0, 0))) + 
    scale_x_discrete(limits = xlimit, labels = xlabel) +
    theme_classic() +
    theme(aspect.ratio = 1.8,
        plot.margin = unit(c(2, 0, 0, 0), "cm"),
        panel.border = element_blank(), axis.line = element_line(colour = "black", linewidth = 1, lineend = "square"),
        axis.ticks = element_line(colour = "black", linewidth = 1), axis.ticks.length = unit(0.3,"cm"),
        axis.text.x = element_text(hjust = .98, vjust = .95, angle = 45, color = "black", size = 30), 
        axis.text.y = element_text(color = "black", size = 30), 
        axis.title.x = element_blank(), 
        axis.title.y = element_text(color = "black", size = 30),
        legend.position = "none")
    ggsave(p, file="test.pdf", width=10, height=14, units="cm")
p}

dot(df, yname, stp, ylimit, xlimit, xlabel, SEM)