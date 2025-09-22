package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
function prime(_rand:go._internal.io.Io_reader.Reader, _bits:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L17"
        if ((_bits < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L18"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("crypto/rand: prime size must be at least 2-bit" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L21"
        go._internal.crypto.internal.randutil.Randutil_maybereadbyte.maybeReadByte(_rand);
        var _b = ((_bits % (8 : go.GoInt) : go.GoInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L24"
        if (_b == ((0u32 : go.GoUInt))) {
            _b = (8u32 : go.GoUInt);
        };
        var _bytes = (new go.Slice<go.GoUInt8>((((_bits + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _p = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L31"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L32"
            {
                var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _bytes), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L33"
                    return { _0 : null, _1 : _err };
                };
            };
            _bytes[(0 : go.GoInt)] = (_bytes[(0 : go.GoInt)] & (((((1 : go.GoInt) << _b : go.GoInt) - (1 : go.GoInt) : go.GoInt) : go.GoUInt8)) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L42"
            if ((_b >= (2u32 : go.GoUInt) : Bool)) {
                _bytes[(0 : go.GoInt)] = (_bytes[(0 : go.GoInt)] | (((3 : go.GoUInt8) << ((_b - (2u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt8)) : go.GoUInt8);
            } else {
                _bytes[(0 : go.GoInt)] = (_bytes[(0 : go.GoInt)] | ((1 : go.GoUInt8)) : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L47"
                if (((_bytes.length) > (1 : go.GoInt) : Bool)) {
                    _bytes[(1 : go.GoInt)] = (_bytes[(1 : go.GoInt)] | ((128 : go.GoUInt8)) : go.GoUInt8);
                };
            };
            _bytes[((_bytes.length) - (1 : go.GoInt) : go.GoInt)] = (_bytes[((_bytes.length) - (1 : go.GoInt) : go.GoInt)] | ((1 : go.GoUInt8)) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L54"
            _p.setBytes(_bytes);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L55"
            if (_p.probablyPrime((20 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L56"
                return { _0 : _p, _1 : (null : go.Error) };
            };
        };
    }
