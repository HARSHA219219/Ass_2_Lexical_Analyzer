int a = 10;
int b = 5;

a++;
b--;

if (a >= b && a != 0) {
    a = a + b;
}

int result = a <=> b;
