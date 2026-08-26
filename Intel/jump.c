void main() {

    int a = 2;
    int b = 5;

    while(a != b) {

        if(a > b) {

            a -= 1;
        } else if(a < b) {

            b -= 1;
        }

        if(a == b) {

            break;
        }
    }
}