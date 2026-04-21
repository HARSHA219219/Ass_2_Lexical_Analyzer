// ============================================
// MiniC MASTER EDGE CASE DEMONSTRATION
// Covers all keywords, operators, literals,
// whitespace, edge cases, errors, etc.
// ============================================

/* Multi-line comment
   Demonstrates every supported feature
*/

int global_var = 999999;
long long_identifier_name_123456789 = 1234567890;
short s = 10;
float pi = 3.14;
double scientific = 2.5e10;
char letter = 'A';
void emptyFunction();

// Extra spaces and tabs below


int    main   (   )    

{

    // Decimal and Hex integers
    int decimal_value = 12345;
    int hex_value = 0x1A3F;

    // Floating point (with exponent)
    float temperature = 36.5;
    double exponential = 1.23e-5;

    // Character constants
    char c1 = 'Z';
    char c2 = '\n';
    char c3 = '\\';

    // String literals
    char *message1 = "Hello, World!";
    char *message2 = "First part " "Second part";

    // Arithmetic operators
    int a = 10 + 5 - 3 * 2 / 1 % 4;

    // Relational + Logical operators
    if (a > 5 && a < 100 || a == 12 || a != 0) {
        a = a + 1;
    }

    if (a >= 10 && a <= 50) {
        a = a - 2;
    }

    // Bitwise operators
    int bit = a & 5 | 3 ^ 2;
    bit = ~bit;

    // Assignment
    bit = a;

    // Increment / Decrement
    bit++;
    bit--;

    // Three-way comparison
    int compare_result = a <=> bit;

    // Array usage
    int array[5];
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

    // Very long identifier
    int extremely_long_variable_name_used_for_testing_edge_cases_123456 = 100;

    // Invalid identifier edge case
    int 123invalid = 5;

    // Invalid characters
    int x = 10 @ 5 # 2;

    // Unterminated string
    char *bad_string = "This string is not closed;

    /* Unclosed comment

    return 0;
}

// Function definition
void emptyFunction() {
}
