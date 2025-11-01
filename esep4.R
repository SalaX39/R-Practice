input <- as.integer(readline("Bir San Jazynyz"))

if(!is.na(input)){
if(input %%2 ==0){
cat(input,"Tak san!\n")
}else{
cat(input,"Jup san!\n")
}
}else{
cat("Tolyksan emes\n")
}
