// ==============================
// MiniC Complete Demonstration
// ==============================

/* Multi-line comment
   Demonstrates all supported features
*/

int global_var = 100;
long big_number = 999999;
short small_num = 10;
float pi = 3.14;
double scientific = 2.5e10;
char letter = 'A';
void emptyFunction();

struct Student {
    int id;
    char grade;
};

int array[5];

int main() {

    // Decimal and Hex integers
    int decimal_value = 12345;
    int hex_value = 0x1A3F;

    // Floating point
    float temperature = 36.5;
    double exponential = 1.23e-5;

    // Character constants
    char c1 = 'Z';
    char c2 = '\n';
    char c3 = '\\';

    // String literals
    char *message1 = "Hello, World!";
    char *message2 = "First part " "Second part";

    // Arithmetic Operators
    int a = 10 + 5 - 3 * 2 / 1 % 4;

    // Relational Operators
    if (a > 5 && a < 100 || a == 12 || a != 0) {
        a = a + 1;
    }

    if (a >= 10 && a <= 50) {
        a = a - 2;
    }

    // Bitwise Operators
    int bit = a & 5 | 3 ^ 2;
    bit = ~bit;

    // Assignment Operator
    bit = a;

    // Increment / Decrement
    bit++;
    bit--;

    // Three-way comparison
    int compare_result = a <=> bit;

    // Array usage
    array[0] = 1;
    array[1] = 2;

    // Nested expressions
    int nested = ((10 + 20) * (30 - 5)) / 5;

    // Switch-case
    switch(a) {
        case 1:
            break;
        case 2:
            continue;
        default:
            a = 0;
    }

    // sizeof(type)
    int size = sizeof(int);

    return 0;
}

// Function declaration
void emptyFunction() {
}
