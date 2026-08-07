#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

int main(void) {
    const char *msg = "Almonte init started\n";
    write(1, msg, 19);
    // simple sleep loop to keep VM alive briefly
    for (int i = 0; i < 5; ++i) {
        sleep(1);
    }
    const char *done = "Almonte init done\n";
    write(1, done, 17);
    return 0;
}
