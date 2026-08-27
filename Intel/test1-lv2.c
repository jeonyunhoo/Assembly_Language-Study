int main() {
    int even_sum = 0; // 짝수의 합
    int odd_sum = 0;  // 홀수의 합
    int i = 1;

    while (i <= 4) {
        if (i % 2 == 0) {
            even_sum += i;
        } else {
            odd_sum += i;
        }
        i++;
    }

    return 0;
}