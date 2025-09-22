package go._internal.crypto.internal.boring.bbig;
import go._internal.unsafe.Unsafe;
function dec(_b:go._internal.crypto.internal.boring.Boring_bigint.BigInt):go.Ref<go._internal.math.big.Big_int_.Int_> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L25"
        if (_b == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L26"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L28"
        if ((_b.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L29"
            return (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        };
        var _x = go._internal.unsafe.Unsafe_slice.slice(new go.Pointer<go._internal.math.big.Big_word.Word>(() -> (go.Go.pointer(_b[(0 : go.GoInt)]).value : go._internal.math.big.Big_word.Word), v -> (go.Go.pointer(_b[(0 : go.GoInt)]).value = (v : go.GoUInt) : go._internal.math.big.Big_word.Word)), (_b.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/bbig/big.go#L32"
        return (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).setBits(_x);
    }
