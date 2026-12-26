#include <fcgi_stdio.h>

#include "assets/sample_output.html.h"

static void send_200_header(const char *content_type) {
  printf("Status: 200 OK\r\n");
  printf("Content-Type: %s\r\n\r\n", content_type);
}

int main(int argc, char * argv[]) {
  // FCGI_Accept() blocks until a new request comes in.
  while (FCGI_Accept() >= 0) {
    send_200_header("text/html; charset=utf-8");
    fwrite(asset_sample_output_html, 1, asset_sample_output_html_len, stdout);
    fflush(stdout);
  }

  return 0;
}