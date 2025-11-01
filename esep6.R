x = 10
greater_than_10 <- x > 10
less_than_10 <- x < 10

if(any(greater_than_10)){
print("x bigger than 10")
}else if (any(less_than_10)){
print("x smaller than 10")
}else{
print("x equal 10")
}