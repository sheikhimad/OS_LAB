
#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>

int main()
{
    char message[] = "Hello! This is my Linux file handling program.\n";
    char buffer[100];

    int fd = open("sampleFile.txt", O_WRONLY | O_CREAT | O_TRUNC, 0644);

    if (fd < 0) {
        perror("File opening failed");
        return 1;
    }

    if (write(fd, message, sizeof(message) - 1) != sizeof(message) - 1) {
        fprintf(stderr, "Writing failed.\n");
        close(fd);
        return 1;
    }

    close(fd);

    printf("Data written successfully.\n");

    fd = open("sampleFile.txt", O_RDONLY);

    if (fd < 0) {
        perror("File reading failed");
        return 1;
    }

    ssize_t n = read(fd, buffer, sizeof(buffer) - 1);

    if (n < 0) {
        perror("Reading failed");
        close(fd);
        return 1;
    }

    buffer[n] = '\0';

    printf("\nContents of the file:\n");
    fflush(stdout);

    if (write(STDOUT_FILENO, buffer, (size_t)n) != n) {
        fprintf(stderr, "Display failed.\n");
        close(fd);
        return 1;
    }

    close(fd);

    return 0;
}
