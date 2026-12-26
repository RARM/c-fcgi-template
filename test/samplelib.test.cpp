#include <gtest/gtest.h>

extern "C" {
  #include "../src/samplelib.h"
}

TEST(SampleLibTest, AddSum) {
  EXPECT_EQ(sum(3), 6);
}