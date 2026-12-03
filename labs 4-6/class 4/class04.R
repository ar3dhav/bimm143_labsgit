#' ---
#' title: "Class 04 First Steps with R, R Language Basics"
#' author: "Architha Dhavala"
#' date: "October 8th, 2026" 
#' username: archidhav
#' ---

#Class 4 my first R script
x <- 1:50
plot(x)
plot(x, sin(x))
plot(x, sin(x), typ="l", col='darkgreen', lwd = 3) 

5 + 3
5 + 3 + 2

x <- 3 * 4
x

r_rocks <- 2 ^ 3
r_rocks

seq(from = 1, to = 10, by = 3)
seq(1, 10)
seq(1, 10, by = 2)


example(seq)


x <- c(1, 5, 3, 4, 2)
y <- c("G", "A", "C", "A")
z <- c(TRUE, FALSE, TRUE, TRUE)
x + 10


x <- c(1, 10, 5)
x + 10
log(x) / 2 + 1


x <- c(56, 95.3, 0.4)
x[2]

x[3] <- 0.5
x

df <- data.frame(
  column1 = c("A", "B", "C"),
  column2 = c(10, 200, 3)
)
df

df[1, ]
df[1, 2]
df$column1

a <- c("A", "G", "G", "A", "C", "G", "T", "A")
b <- c("A", "G", "A", "A", "C", "T", "T", "A")

ind <- which(a != b)
paste(a[ind], ind, b[ind], sep = "")

ind <- which(a == b)
paste(a[ind], ind, b[ind], sep = "")

