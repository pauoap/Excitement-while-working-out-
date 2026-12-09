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
#extinction
v<-0
history2<-numeric(40)
for(trial in 1:40) {
  if (trial<=20){
    lambda<-1
  }else{
    lambda<-0
  }
error <- lambda-v
v<-v+alpha*beta*error
history2[trial]<-v
}
history2
plot(1:40, history2,type="l", ylim= c(0,1),
     xlab="exercise number", ylab= "expected pleasantness during exercising",main= "pleasant feeling stops")

#learning rate comparison
lambda<-1
alpha_slow<- 0.1
v<-0
history_slow<- numeric(30)
for(trial in 1:30){
  error<-lambda-v
  v<-v+alpha_slow*beta*error
  history_slow[trial]<-v
}
history_slow
lambda<-1
alpha_fast<- 0.6
v<-0
history_fast<- numeric(30)
for(trial in 1:30){
  error<-lambda-v
  v<-v+alpha_fast*beta*error
  history_fast[trial]<-v
}
history_fast
plot(1:30, history_slow, type = "l", ylim = c(0, 1),
     xlab = "exercise number", ylab = "expected pleasantness during exercising", main = "effect of learning rate")
lines(1:30, history, lty = 2)
lines(1:30, history_fast, lty = 3)
legend("bottomright", legend = c("alpha = 0.1", "alpha = 0.3", "alpha = 0.6"), lty = c(1, 2, 3))