package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
function int_(_rand:go._internal.io.Io_reader.Reader, _max:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Error; } {
        var _n = (null : go.Ref<go._internal.math.big.Big_int_.Int_>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L63"
        if ((_max.sign() <= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L64"
            throw new go.AnyInterface(("crypto/rand: argument to Int is <= 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        _n = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L67"
        _n.sub(_max, _n.setUint64((1i64 : go.GoUInt64)));
        var _bitLen = (_n.bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L70"
        if (_bitLen == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L72"
            return { _0 : _n, _1 : _err };
        };
        var _k = (((_bitLen + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt);
        var _b = ((_bitLen % (8 : go.GoInt) : go.GoInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L78"
        if (_b == ((0u32 : go.GoUInt))) {
            _b = (8u32 : go.GoUInt);
        };
        var _bytes = (new go.Slice<go.GoUInt8>((_k : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L84"
        while (true) {
            {
                var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _bytes);
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L86"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L87"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            _bytes[(0 : go.GoInt)] = (_bytes[(0 : go.GoInt)] & (((((1 : go.GoInt) << _b : go.GoInt) - (1 : go.GoInt) : go.GoInt) : go.GoUInt8)) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L94"
            _n.setBytes(_bytes);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L95"
            if ((_n.cmp(_max) < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/util.go#L96"
                return { _0 : _n, _1 : _err };
            };
        };
    }
