#import "NativeAdd.hpp"

// Swift用のブリッジ関数（別名で定義）
extern "C" {
    int swiftAddIntNative(int a, int b) {
        return addIntNative(a, b);
    }
}