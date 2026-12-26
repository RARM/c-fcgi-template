#include <fcgi_stdio.h>

#include "assets/sample_output.html.h"

void http_resp_header_200(char * content_type) {
  printf("Status: 200 OK\r\n");
  printf("Content-type: %s\r\n\r\n", content_type);
}

int main(int argc, char * argv[]) {
  // FCGI_Accept() blocks until a new request comes in.
  while (FCGI_Accept() >= 0) {
    http_resp_header_200("text/html");
    for (int i = 0; i < asset_sample_output_html_len; i++) {
      putchar(asset_sample_output_html[i]);
    }
  }

  return 0;
}