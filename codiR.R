#Chisquare test
v1<-scan("/dades/nuria.lopez.encinas/MSS/pràctica3/random_numbers.txt",what=numeric(),quiet=TRUE) # Llegir els valors generats per el vostre RNG
set.seed(7)
v2=runif(1000, min=0, max=1) # S’ha de comparer amb una normal?

summary(v1)
summary(v2)

plot(v1)
plot(v2)

hist(v1)
hist(v2)

boxplot(v1)
boxplot(v2)

# Afegiu més intervals.
# Els intervals son els correctes?
taula_v1=data.frame(x1=v1)
taula_v1_cat=transform(taula_v1, cat = ifelse(x1 < 0.1,"0,1",
                                              ifelse(x1 < 0.2,"0,2",
                                                     ifelse(x1 < 0.3,"0,3",
                                                            ifelse(x1 < 0.4,"0.4",
                                                                   ifelse(x1 < 0.5,"0,5",
                                                                          ifelse(x1 < 0.6,"0,6",
                                                                                 ifelse(x1 < 0.7,"0,7",
                                                                                        ifelse(x1 < 0.8,"0.8",
                                                                                               ifelse(x1 < 0.9,"0,9",
                                                                                                      ifelse(x1 <1,"1","Inf")))))))))))

tR=table(cut(v1,c(-Inf,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1,Inf),c("-Inf,0.1","0.1,0.2","0.2,0.3","0.3,0.4","0.4,0.5","0.5,0.6","0.6,0.7","0.7,0.8","0.8,0.9","0.9,1","1,Inf")))
taula_TR=data.frame(x1=tR)
# Afegiu més intervals.
# Els intervals son els correctes?
taula_v2=data.frame(x2=v2)
taula_v2_cat=transform(taula_v2, cat = ifelse(x2 < 0.1,"0,1",
                                              ifelse(x2 < 0.2,"0,2",
                                                     ifelse(x2 < 0.3,"0,3",
                                                            ifelse(x2 < 0.4,"0.4",
                                                                   ifelse(x2 < 0.5,"0,5",
                                                                          ifelse(x2 < 0.6,"0,6",
                                                                                 ifelse(x2 < 0.7,"0,7",
                                                                                        ifelse(x2 < 0.8,"0.8",
                                                                                               ifelse(x2 < 0.9,"0,9",
                                                                                                      ifelse(x2 <1,"1","Inf")))))))))))
#Counting the amount of elements in each category
taula_freq_v1=as.data.frame(with(taula_v1_cat, table(cat)))
taula_freq_v2=as.data.frame(with(taula_v2_cat, table(cat)))
#Creation of the table containing the frequencies of both distributions
taula_freq=data.frame(x1=taula_freq_v1[2],x2=taula_freq_v2[2])
#Chisquare test
Test=chisq.test(taula_freq, correct=FALSE)
Test

install.packages("fitdistrplus")
library(fitdistrplus)

# Ajusta un modelo de distribución uniforme a los datos
ajust_unif <- fitdist(v1, "unif")
gof_uniforme <- gofstat(ajust_unif)
print(gof_uniforme)
hist(v1, breaks = 20, freq = FALSE, main = "Histograma de los datos")
curve(dunif(x, min = ajust_unif$estimate[1], max = ajust_unif$estimate[2]), 
      col = "blue", lwd = 2, add = TRUE, yaxt = "n")


ajust_norm <- fitdist(v1, "norm")
gof_normal <- gofstat(ajust_norm)
print(gof_normal)
hist(v1, breaks = 20, freq = FALSE, main = "Histograma de los datos")
curve(dnorm(x, mean = ajust_norm$estimate[1], sd = ajust_norm$estimate[2]), 
      col = "blue", lwd = 2, add = TRUE, yaxt = "n")

ajust_exp <- fitdist(v1, "exp")
gof_exp <- gofstat(ajust_exp)
print(gof_exp)
hist(v1, breaks = 20, freq = FALSE, main = "Histograma de los datos")
curve(dexp(x, rate = ajust_exp$estimate[1]), 
      col = "blue", lwd = 2, add = TRUE, yaxt = "n")

descdist(v1, boot=1000)
