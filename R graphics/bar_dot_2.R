library(ggplot2)
library(readxl)
library(RColorBrewer)
setwd("~/Desktop")

# bar-dot plot
# data input
df <- read_excel("Stae S2 cell RIP_darc1.xlsx")
df2 <- read_excel("Stae S2 cell RIP_darc1 2.xlsx")
yname = "Fold enrichment"
stp = .5
ylimit = stp*ceiling(max(df2[2])/stp)
xlimit = c("pre","darc1")
xlabel = c("pre","darc1")
set.seed(27)

bardot <- function(df, df2, yname, stp, ylimit, xlimit, xlabel) {
  p <- ggplot() + 
    geom_col(data=df, aes_string(y=names(df)[2], x=names(df)[1]), width=0.6, fill = "white", colour = "black", size=1) + 
    geom_errorbar(data=df, aes_string(x=names(df)[1], ymin=names(df)[3], ymax=names(df)[4]), width=.3, size=1) +
    geom_point(data=df2, aes_string(y=names(df2)[2], x=names(df2)[1]), position = position_jitter(width = 0.25, seed = 5), shape = 21, size=2.8, fill = "white", stroke = .7) +
    scale_y_continuous(name=yname, limits=c(0, 2), breaks=seq(0,2,stp), expand=expansion(mult = c(0, 0))) + 
    scale_x_discrete(limits = xlimit, labels = xlabel) +
    theme_classic() +
    theme(aspect.ratio = 1.8,
          plot.margin = unit(c(2, 0, 0, 0), "cm"),
          panel.border = element_blank(), axis.line = element_line(colour = "black", size = 1, lineend = "square"),
          axis.ticks = element_line(colour = "black", size = 1), axis.ticks.length = unit(0.3,"cm"),
          axis.text.x = element_text(hjust = .98, vjust = .95, angle = 45, color = "black", size = 30), 
          axis.text.y = element_text(color = "black", size = 30), 
          axis.title.x = element_blank(),
          axis.title.y = element_text(color = "black", size = 30))
  ggsave(p, file="test.pdf", width=7, height=10.5, units="cm")
  p}

bardot(df, df2, yname, stp, ylimit, xlimit, xlabel)
