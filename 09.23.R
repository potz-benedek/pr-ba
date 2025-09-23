library(tidyverse)
library(wooldridge)

ceo <- ceosal1

ggplot(data = ceo,
       mapping = aes(y = salary,
                     x = roe)) +
  geom_point()

ggplot(data = ceo,
       mapping = aes(x = salary)) +
  geom_histogram(binwidth = 100) +
  scale_x_continuous(breaks = seq(0, 15000, by = 3000))

cutoff <- 3000
ceo <- ceo[ceo$salary < cutoff, ]

roe_salary_plot <- ggplot(data = ceo,
                          mapping = aes(y = salary,
                                        x = roe))

roe_salary_plot +
  geom_point() +
  geom_smooth(method = 'lm')

ceo$industry <- factor(with(ceo,
                            ifelse(indus == 1, 'industrial',
                                     ifelse(finance == 1, 'financial',
                                            ifelse(consprod == 1, 'consumer prod', 'transport and utility')))))
                    roe_salary_plot <- ggplot(data = ceo,
                                              mapping = aes(y = salary,
                                                            x = roe))
roe_salary_plot +
  geom_point(aes(colour = industry)) +
  geom_smooth(method = lm,
              colour = 'black') +
  labs(y = 'Salary ($1000)',
       x = 'ROE',
       color = 'Industry',
       shape = 'Industry') +
  theme_minimal() +
  theme(legend.position = c(0.85, 0.85))

#save the plot
getwd()
setwd("C:\Users\potzb\Downloads\econometrics)

ggsave()
  
