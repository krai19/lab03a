#include <iostream>
#include "tddFuncs.h"
#include "WordCount.h"
using namespace std;

using std::cout;
using std::endl;

// void assertEquals(const char * const expected, 
// 		  const char * const actual, 
// 		  std::string message,
// 		  int lineNumber) {
//     ASSERT_EQUALS(getTotalWords("hello world"), 2);
// }

int main() {
  cout << "Running tests from: " << __FILE__ << endl;

  WordCount wc;
	ASSERT_EQUALS("can't", WordCount::makeValidWord("can't"));

  return 0;
}
