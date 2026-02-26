#define VIDEO_MEMORY 0xb8000
#define WHITE_ON_BLACK 0x0f
#define GREEN_ON_BLACK 0x0a
#define MAX_COLS 80
#define MAX_ROWS 25

int cursor_offset = 0;

void print_char(char character, char color_attribute) {
    volatile char* vidmem = (volatile char*) VIDEO_MEMORY;

    if (character == '\n') {
        int current_row = cursor_offset / (2 * MAX_COLS);
        cursor_offset = (current_row + 1) * (2 * MAX_COLS);
        return;
    }

    vidmem[cursor_offset] = character;
    vidmem[cursor_offset + 1] = color_attribute;

    cursor_offset += 2;
}

void print(char* message, char color) {
    int i = 0;
    while (message[i] != 0) {
        print_char(message[i], color);
        ++i;
    }
}

void clean_screen() {
    cursor_offset = 0;
    for (int i = 0; i < MAX_COLS * MAX_ROWS; ++i) {
        print_char(' ', WHITE_ON_BLACK);
    }
    cursor_offset = 0;
}

void main() {
    clean_screen();
    print("Hello, World!\n", WHITE_ON_BLACK);

    while (1);    
}

// void main() {
//     char* video_memory = (char*) 0xb8000;
//     video_memory += 1440;
//     *video_memory = 'X';
//     *(video_memory + 1) = 0x0a;
//     *(video_memory + 2) = 'Y';
//     *(video_memory + 3) = 0x0f;
// }
