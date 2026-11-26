set.seed(123)
df = data.frame(Therapieerfolg = NA,
                Erfahrung = sample(1:2, 52, replace=TRUE, prob=c(.5, .5)),
                Konfrontativ = round(rnorm(52, 45, 19)))
df$Erfahrung = factor(df$Erfahrung, levels = 1:2, labels = c("niedrig", "hoch"))

df$Therapieerfolg[df$Erfahrung == "niedrig"] = round(faux::rnorm_pre(df$Konfrontativ[df$Erfahrung == "niedrig"], mu = 52, sd = 10, r = -0.61))
df$Therapieerfolg[df$Erfahrung == "hoch"]    = round(faux::rnorm_pre(df$Konfrontativ[df$Erfahrung == "hoch"],    mu = 78, sd = 10, r = 0.85))

model = lm(Therapieerfolg ~ Erfahrung * Konfrontativ, data = df)
summary(model)

write.csv(df, "df.csv", row.names = FALSE)