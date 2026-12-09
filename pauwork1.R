alpha <- 0.3
beta <- 0.5
lambda <- 1
v <- 0
history <- numeric(30)
for (trial in 1:30) {
  error <- lambda - v
  v<- v + alpha* beta* error
  history[trial]<-v
}
history


