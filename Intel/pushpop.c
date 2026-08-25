#include <stdio.h>

int stack[100];
int top = -1;

void push(int value) {
    top++;
    stack[top] = value;
}

int pop() {
    int value = stack[top];
    top--;
    return value;
}

int main() {
    push(10);
    push(20);

    printf("%d\n", pop());
    printf("%d\n", pop());
    return 0;
}
// c언어에는 없는 push, pop을 어떻게든 꾸역꾸역 만듦