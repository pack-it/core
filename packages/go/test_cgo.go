package main

/*
#include <stdio.h>

void test() {
	printf("Writing C inside Go code???\n");
}
*/
import "C"
import "fmt"

func main() {
	fmt.Println("Let's see if calling C code actually works :O")

	C.test()
}
