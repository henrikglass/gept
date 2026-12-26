
#define TEST_EMBED_SIZE \
    1 + gept_SIZEOF(examples/test_embed.txt)dnl
static const unsigned char TEST_EMBED[] = {
gept_EMBED(examples/test_embed.txt)dnl
};

static const unsigned char MAKEFILE[] = {
gept_EMBED(makefile)dnl
};

static const unsigned char RANDOM[] = {
gept_EMBED_LIM(/dev/urandom, 10)dnl
};

static const unsigned char ZEORES[] = {
gept_EMBED_LIM(/dev/zero, 10)dnl
};

static const char *MACHINE_INFO = 
gept_CMD(uname -a | sed "s/^/    \"/;s/$/\"/")dnl
;

static const char *IP_INFO = 
gept_CMD(ip -br addr show | sed "s/^/    \"/;s/$/\\\n\"/")dnl
;

static const char *DATE =
gept_PYTHON(\[
from datetime import datetime
print("    \"" + str(datetime.now()) + "\"")
\])dnl
;

static const long long int fib[] = {
    [0] = 0,
    [1] = 1,
gept_PYTHON(\[
s = ""
n_0 = 0
n_1 = 1
for i in range(2, 50):
    n_2 = n_1 + n_0
    s += f"    [{i}] = {n_2},\n"
    n_0 = n_1
    n_1 = n_2
print(s, end="")
\])dnl
};

static const char *fizzbuzz[] = {
gept_PYTHON(\[
for i in range(1, 101):
    if i % 15 == 0:
        print("    \"FizzBuzz\",")
    elif i % 3 == 0:
        print("    \"Fizz\",")
    elif i % 5 == 0:
        print("    \"Buzz\",")
    else:
        print("    \"" + str(i) + "\",")
\])dnl
};
