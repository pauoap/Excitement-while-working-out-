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
plot(1:30, history,type="l", ylim= c(0,1),
     xlab="exercises number",ylab="expected pleasantness during exercising",main="Rescorla-Wagner Simulation: workout cue and pleasant feeling" )
