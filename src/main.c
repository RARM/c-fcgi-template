// #include <fcgi_stdio.h>
#include <stdio.h>

int main(int argc, char * argv[]) {
  printf("Hello, world!\n");

  // FCGI_Accept() blocks until a new request comes in.
  // while (FCGI_Accept() >= 0) {
  //   // 
  // }

  return 0;
}