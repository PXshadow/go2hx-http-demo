package go._internal.crypto.internal.boring.bbig;
import go._internal.unsafe.Unsafe;
function enc(_b:go.Ref<go._internal.math.big.Big_int_.Int_>):go._internal.crypto.internal.boring.Boring_bigint.BigInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L14"
        if (({
            final value = _b;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L15"
            return null;
        };
        var _x = _b.bits();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L18"
        if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L19"
            return (new go.Slice<go.GoUInt>(0, 0, ...[]).__setNumber32__() : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L21"
        return go._internal.unsafe.Unsafe_slice.slice(new go.Pointer<go.GoUInt>(() -> (go.Go.pointer(_x[(0 : go.GoInt)]).value : go.GoUInt), v -> (go.Go.pointer(_x[(0 : go.GoInt)]).value = (v : go._internal.math.big.Big_word.Word) : go.GoUInt)), (_x.length));
    }
