package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function jacobi(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L938"
        if ((((@:checkr _y ?? throw "null pointer dereference")._abs.length == (0 : go.GoInt)) || (((@:checkr _y ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L939"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("big: invalid 2nd argument to Int.Jacobi: need odd integer but got %s" : go.GoString), new go.AnyInterface((_y.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _a:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _b:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _c:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L947"
        _a.set(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L948"
        _b.set(_y);
        var _j = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L951"
        if (_b._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L952"
            if (_a._neg) {
                _j = (-1 : go.GoInt);
            };
            _b._neg = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L958"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L959"
            if (_b.cmp(go._internal.math.big.Big__intone._intOne) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L960"
                return _j;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L962"
            if ((_a._abs.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L963"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L965"
            _a.mod((go.Go.setRef(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L966"
            if ((_a._abs.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L967"
                return (0 : go.GoInt);
            };
            var _s = (_a._abs._trailingZeroBits() : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L973"
            if ((_s & (1u32 : go.GoUInt) : go.GoUInt) != ((0u32 : go.GoUInt))) {
                var _bmod8 = (_b._abs[(0 : go.GoInt)] & (7u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L975"
                if (((_bmod8 == (3u32 : go._internal.math.big.Big_word.Word)) || (_bmod8 == (5u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
                    _j = -_j;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L979"
            _c.rsh((go.Go.setRef(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _s);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L982"
            if ((((_b._abs[(0 : go.GoInt)] & (3u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == (3u32 : go._internal.math.big.Big_word.Word)) && ((_c._abs[(0 : go.GoInt)] & (3u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == (3u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
                _j = -_j;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L985"
            _a.set((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L986"
            _b.set((go.Go.setRef(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        };
    }
