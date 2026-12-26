#include <stdlib.h>
#include <string.h>

#include <fcgi_stdio.h>

#include "samplelib.h"
#include "assets/sample_output.html.h"

static void send_200_header(const char *content_type) {
  printf("Status: 200 OK\r\n");
  printf("Content-Type: %s\r\n\r\n", content_type);
}

void parse_path(char * path, int * num) {
  if (strlen(path) > 6) {
    char * segment = path + 6;
    *num = atoi(segment);
  }
}

int main(int argc, char * argv[]) {
  // FCGI_Accept() blocks until a new request comes in.
  while (FCGI_Accept() >= 0) {
    char * path = getenv("DOCUMENT_URI");
    if (strncmp(path, "/demo", 5) == 0) {
      int total = 0;
      parse_path(path, &total);

      send_200_header("text/plain; charset=utf-8");
      printf("Sum: %d\n", sum(total));
    
    } else {
      send_200_header("text/html; charset=utf-8");
      fwrite(asset_sample_output_html, 1, asset_sample_output_html_len, stdout);
      fflush(stdout);
    }
  }

  return 0;
}