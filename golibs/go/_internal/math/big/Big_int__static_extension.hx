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
@:keep @:allow(go._internal.math.big.Big.Int__asInterface) class Int__static_extension {
    @:keep
    @:tdfield
    static public function _scaleDenom( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _f:go._internal.math.big.Big_t_nat.T_nat):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L471"
        if ((_f.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L472"
            _z.set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L473"
            return;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._mul((@:checkr _x ?? throw "null pointer dereference")._abs, _f);
        (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
    }
    @:keep
    @:tdfield
    static public function probablyPrime( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.GoInt):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L36"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L37"
            throw new go.AnyInterface(("negative n for ProbablyPrime" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L39"
        if (((@:checkr _x ?? throw "null pointer dereference")._neg || ((@:checkr _x ?? throw "null pointer dereference")._abs.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L40"
            return false;
        };
        {};
        var _w = ((@:checkr _x ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L49"
        if ((((@:checkr _x ?? throw "null pointer dereference")._abs.length == (1 : go.GoInt)) && (_w < (64u32 : go._internal.math.big.Big_word.Word) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L50"
            return ((2891462833508853932i64 : go.GoUInt64) & (((1i64 : go.GoUInt64) << _w : go.GoUInt64)) : go.GoUInt64) != ((0i64 : go.GoUInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L53"
        if ((_w & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L54"
            return false;
        };
        {};
        {};
        var _rA:go.GoUInt32 = (0 : go.GoUInt32), _rB:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L61"
        {
            final __value__ = (32 : go.GoInt);
            if (__value__ == ((32 : go.GoInt))) {
                _rA = ((@:checkr _x ?? throw "null pointer dereference")._abs._modW((-167749201u32 : go._internal.math.big.Big_word.Word)) : go.GoUInt32);
                _rB = ((@:checkr _x ?? throw "null pointer dereference")._abs._modW((-346889229u32 : go._internal.math.big.Big_word.Word)) : go.GoUInt32);
            } else if (__value__ == ((64 : go.GoInt))) {
                var _r = ((@:checkr _x ?? throw "null pointer dereference")._abs._modW((820596253u32 : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
                _rA = ((_r % (-167749201u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt32);
                _rB = ((_r % (-346889229u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt32);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L70"
                throw new go.AnyInterface(("math/big: invalid word size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L73"
        if ((((((((((((((((_rA % (3u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) || (_rA % (5u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (7u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (11u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (13u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (17u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (19u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (23u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rA % (37u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rB % (29u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rB % (31u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rB % (41u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rB % (43u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || (_rB % (47u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32)) : Bool) || ((_rB % (53u32 : go.GoUInt32) : go.GoUInt32) == (0u32 : go.GoUInt32)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L75"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L78"
        return ((@:checkr _x ?? throw "null pointer dereference")._abs._probablyPrimeMillerRabin((_n + (1 : go.GoInt) : go.GoInt), true) && (@:checkr _x ?? throw "null pointer dereference")._abs._probablyPrimeLucas() : Bool);
    }
    @:keep
    @:tdfield
    static public function unmarshalJSON( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L79"
        if ((_text : go.GoString) == (("null" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L80"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L82"
        return _z.unmarshalText(_text);
    }
    @:keep
    @:tdfield
    static public function marshalJSON( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L70"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L71"
            return { _0 : ((("null" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L73"
        return { _0 : (@:checkr _x ?? throw "null pointer dereference")._abs._itoa((@:checkr _x ?? throw "null pointer dereference")._neg, (10 : go.GoInt)), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L58"
        {
            var __tmp__ = _z._setFromScanner(go.Go.asInterface(go._internal.bytes.Bytes_newreader.newReader(_text), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader })), (0 : go.GoInt)), __7:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L59"
                return go._internal.fmt.Fmt_errorf.errorf(("math/big: cannot unmarshal %q into a *big.Int" : go.GoString), new go.AnyInterface(_text, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L61"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalText( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        var _text = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L50"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L51"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : ((("<nil>" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
                _text = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L53"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (@:checkr _x ?? throw "null pointer dereference")._abs._itoa((@:checkr _x ?? throw "null pointer dereference")._neg, (10 : go.GoInt)), _1 : (null : go.Error) };
            _text = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function gobDecode( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _buf:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L34"
        if ((_buf.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.math.big.Big_int_.Int_() : go._internal.math.big.Big_int_.Int_);
                var x = (_z : go._internal.math.big.Big_int_.Int_);
                x._neg = __tmp__?._neg;
                x._abs = __tmp__?._abs;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L37"
            return (null : go.Error);
        };
        var _b = (_buf[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L40"
        if ((_b >> (1i64 : go.GoUInt64) : go.GoUInt8) != ((1 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L41"
            return go._internal.fmt.Fmt_errorf.errorf(("Int.GobDecode: encoding version %d not supported" : go.GoString), new go.AnyInterface((_b >> (1i64 : go.GoUInt64) : go.GoUInt8), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))));
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = (_b & (1 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._setBytes((_buf.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L45"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function gobEncode( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L19"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L20"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        var _buf = (new go.Slice<go.GoUInt8>(((1 : go.GoInt) + (((@:checkr _x ?? throw "null pointer dereference")._abs.length) * (4 : go.GoInt) : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _i = ((@:checkr _x ?? throw "null pointer dereference")._abs._bytes(_buf) - (1 : go.GoInt) : go.GoInt);
        var _b = (2 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L25"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _b = (_b | ((1 : go.GoUInt8)) : go.GoUInt8);
        };
        _buf[(_i : go.GoInt)] = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intmarsh.go#L29"
        return { _0 : (_buf.__slice__(_i) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function scan( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _s:go._internal.fmt.Fmt_scanstate.ScanState, _ch:go.GoInt32):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L237"
        _s.skipSpace();
        var _base = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L239"
        {
            final __value__ = _ch;
            if (__value__ == ((98 : go.GoInt32))) {
                _base = (2 : go.GoInt);
            } else if (__value__ == ((111 : go.GoInt32))) {
                _base = (8 : go.GoInt);
            } else if (__value__ == ((100 : go.GoInt32))) {
                _base = (10 : go.GoInt);
            } else if (__value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32))) {
                _base = (16 : go.GoInt);
            } else if (__value__ == ((115 : go.GoInt32)) || __value__ == ((118 : go.GoInt32))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L251"
                return go._internal.errors.Errors_new_.new_(("Int.Scan: invalid verb" : go.GoString));
            };
        };
        var __tmp__ = _z._scan(go.Go.asInterface((new go._internal.math.big.Big_t_bytereader.T_byteReader(_s) : go._internal.math.big.Big_t_bytereader.T_byteReader), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_bytereaderdott_bytereader.__type__godot_internaldotmathdotbigdotBig_t_bytereaderdotT_byteReader), _base), __7:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._0, __8:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L254"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _scan( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var __tmp__ = go._internal.math.big.Big__scansign._scanSign(_r), _neg:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L183"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L184"
            return { _0 : null, _1 : (0 : go.GoInt), _2 : _err };
        };
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._abs._scan(_r, _base, false);
            (@:checkr _z ?? throw "null pointer dereference")._abs = @:tmpset0 __tmp__._0;
            _base = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._3;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L189"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L190"
            return { _0 : null, _1 : _base, _2 : _err };
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && _neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L194"
        return { _0 : _z, _1 : _base, _2 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function format( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _s:go._internal.fmt.Fmt_state.State, _ch:go.GoInt32):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        var _base:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L69"
        {
            final __value__ = _ch;
            if (__value__ == ((98 : go.GoInt32))) {
                _base = (2 : go.GoInt);
            } else if (__value__ == ((111 : go.GoInt32)) || __value__ == ((79 : go.GoInt32))) {
                _base = (8 : go.GoInt);
            } else if (__value__ == ((100 : go.GoInt32)) || __value__ == ((115 : go.GoInt32)) || __value__ == ((118 : go.GoInt32))) {
                _base = (10 : go.GoInt);
            } else if (__value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32))) {
                _base = (16 : go.GoInt);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L80"
                go._internal.fmt.Fmt_fprintf.fprintf(_s, ("%%!%c(big.Int=%s)" : go.GoString), new go.AnyInterface(_ch, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int32_kind))), new go.AnyInterface((_x.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L81"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L84"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L85"
            go._internal.fmt.Fmt_fprint.fprint(_s, new go.AnyInterface(("<nil>" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L86"
            return;
        };
        var _sign = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L91"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _sign = ("-" : go.GoString);
        } else if (_s.flag((43 : go.GoInt))) {
            _sign = ("+" : go.GoString);
        } else if (_s.flag((32 : go.GoInt))) {
            _sign = (" " : go.GoString);
        };
        var _prefix = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L102"
        if (_s.flag((35 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L103"
            {
                final __value__ = _ch;
                if (__value__ == ((98 : go.GoInt32))) {
                    _prefix = ("0b" : go.GoString);
                } else if (__value__ == ((111 : go.GoInt32))) {
                    _prefix = ("0" : go.GoString);
                } else if (__value__ == ((120 : go.GoInt32))) {
                    _prefix = ("0x" : go.GoString);
                } else if (__value__ == ((88 : go.GoInt32))) {
                    _prefix = ("0X" : go.GoString);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L114"
        if (_ch == ((79 : go.GoInt32))) {
            _prefix = ("0o" : go.GoString);
        };
        var _digits = (@:checkr _x ?? throw "null pointer dereference")._abs._utoa(_base);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L119"
        if (_ch == ((88 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L121"
            if (_digits != null) for (_i => _d in _digits) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L122"
                if ((((97 : go.GoUInt8) <= _d : Bool) && (_d <= (122 : go.GoUInt8) : Bool) : Bool)) {
                    _digits[(_i : go.GoInt)] = ((65 : go.GoUInt8) + ((_d - (97 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
                };
            };
        };
        var _left:go.GoInt = (0 : go.GoInt);
        var _zeros:go.GoInt = (0 : go.GoInt);
        var _right:go.GoInt = (0 : go.GoInt);
        var __tmp__ = _s.precision(), _precision:go.GoInt = __tmp__._0, _precisionSet:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L135"
        if (_precisionSet) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L136"
            if (((_digits.length) < _precision : Bool)) {
                _zeros = (_precision - (_digits.length) : go.GoInt);
            } else if ((((_digits.length) == ((1 : go.GoInt)) && _digits[(0 : go.GoInt)] == ((48 : go.GoUInt8)) : Bool) && (_precision == (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L140"
                return;
            };
        };
        var _length = ((((_sign.length) + (_prefix.length) : go.GoInt) + _zeros : go.GoInt) + (_digits.length) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L146"
        {
            var __tmp__ = _s.width(), _width:go.GoInt = __tmp__._0, _widthSet:Bool = __tmp__._1;
            if ((_widthSet && (_length < _width : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L147"
                {
                    var _d = (_width - _length : go.GoInt);
                    if (_s.flag((45 : go.GoInt))) {
                        _right = _d;
                    } else if ((_s.flag((48 : go.GoInt)) && !_precisionSet : Bool)) {
                        _zeros = _d;
                    } else {
                        _left = _d;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L161"
        go._internal.math.big.Big__writemultiple._writeMultiple(_s, (" " : go.GoString), _left);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L162"
        go._internal.math.big.Big__writemultiple._writeMultiple(_s, _sign?.__copy__(), (1 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L163"
        go._internal.math.big.Big__writemultiple._writeMultiple(_s, _prefix?.__copy__(), (1 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L164"
        go._internal.math.big.Big__writemultiple._writeMultiple(_s, ("0" : go.GoString), _zeros);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L165"
        _s.write(_digits);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L166"
        go._internal.math.big.Big__writemultiple._writeMultiple(_s, (" " : go.GoString), _right);
    }
    @:keep
    @:tdfield
    static public function string( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L40"
        return _x.text((10 : go.GoInt))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function append( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _buf:go.Slice<go.GoUInt8>, _base:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L31"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L32"
            return (_buf.__append__(...((("<nil>" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L34"
        return (_buf.__append__(...((@:checkr _x ?? throw "null pointer dereference")._abs._itoa((@:checkr _x ?? throw "null pointer dereference")._neg, _base) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function text( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _base:go.GoInt):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L22"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L23"
            return ("<nil>" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L25"
        return ((@:checkr _x ?? throw "null pointer dereference")._abs._itoa((@:checkr _x ?? throw "null pointer dereference")._neg, _base) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sqrt( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1315"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1316"
            throw new go.AnyInterface(("square root of negative number" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sqrt((@:checkr _x ?? throw "null pointer dereference")._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1320"
        return _z;
    }
    @:keep
    @:tdfield
    static public function not( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1299"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1303"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne);
        (@:checkr _z ?? throw "null pointer dereference")._neg = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1309"
        return _z;
    }
    @:keep
    @:tdfield
    static public function xor( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1269"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg == ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1270"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                var _x1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._xor(_x1, _y1);
                (@:checkr _z ?? throw "null pointer dereference")._neg = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1276"
                return _z;
            };
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._xor((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1282"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1286"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            {
                final __tmp__0 = _y;
                final __tmp__1 = _x;
                _x = @:binopAssign __tmp__0;
                _y = @:binopAssign __tmp__1;
            };
        };
        var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _z ?? throw "null pointer dereference")._abs._xor((@:checkr _x ?? throw "null pointer dereference")._abs, _y1), go._internal.math.big.Big__natone._natOne);
        (@:checkr _z ?? throw "null pointer dereference")._neg = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1294"
        return _z;
    }
    @:keep
    @:tdfield
    static public function or( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1239"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg == ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1240"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                var _x1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _z ?? throw "null pointer dereference")._abs._and(_x1, _y1), go._internal.math.big.Big__natone._natOne);
                (@:checkr _z ?? throw "null pointer dereference")._neg = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1246"
                return _z;
            };
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._or((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1252"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1256"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            {
                final __tmp__0 = _y;
                final __tmp__1 = _x;
                _x = @:binopAssign __tmp__0;
                _y = @:binopAssign __tmp__1;
            };
        };
        var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _z ?? throw "null pointer dereference")._abs._andNot(_y1, (@:checkr _x ?? throw "null pointer dereference")._abs), go._internal.math.big.Big__natone._natOne);
        (@:checkr _z ?? throw "null pointer dereference")._neg = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1264"
        return _z;
    }
    @:keep
    @:tdfield
    static public function andNot( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1206"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg == ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1207"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                var _x1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._andNot(_y1, _x1);
                (@:checkr _z ?? throw "null pointer dereference")._neg = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1213"
                return _z;
            };
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._andNot((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1219"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1222"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            var _x1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _z ?? throw "null pointer dereference")._abs._or(_x1, (@:checkr _y ?? throw "null pointer dereference")._abs), go._internal.math.big.Big__natone._natOne);
            (@:checkr _z ?? throw "null pointer dereference")._neg = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1227"
            return _z;
        };
        var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._and((@:checkr _x ?? throw "null pointer dereference")._abs, _y1);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1234"
        return _z;
    }
    @:keep
    @:tdfield
    static public function and( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1176"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg == ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1177"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                var _x1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _z ?? throw "null pointer dereference")._abs._or(_x1, _y1), go._internal.math.big.Big__natone._natOne);
                (@:checkr _z ?? throw "null pointer dereference")._neg = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1183"
                return _z;
            };
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._and((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1189"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1193"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            {
                final __tmp__0 = _y;
                final __tmp__1 = _x;
                _x = @:binopAssign __tmp__0;
                _y = @:binopAssign __tmp__1;
            };
        };
        var _y1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _y ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._andNot((@:checkr _x ?? throw "null pointer dereference")._abs, _y1);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1201"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setBit( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _i:go.GoInt, _b:go.GoUInt):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1159"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1160"
            throw new go.AnyInterface(("negative bit index" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1162"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            var _t = ((@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
            _t = _t._setBit(_t, (_i : go.GoUInt), (_b ^ (1u32 : go.GoUInt) : go.GoUInt));
            (@:checkr _z ?? throw "null pointer dereference")._abs = _t._add(_t, go._internal.math.big.Big__natone._natOne);
            (@:checkr _z ?? throw "null pointer dereference")._neg = (((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1167"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._setBit((@:checkr _x ?? throw "null pointer dereference")._abs, (_i : go.GoUInt), _b);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1171"
        return _z;
    }
    @:keep
    @:tdfield
    static public function bit( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _i:go.GoInt):go.GoUInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1136"
        if (_i == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1138"
            if ((((@:checkr _x ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1139"
                return (((@:checkr _x ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1141"
            return (0u32 : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1143"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1144"
            throw new go.AnyInterface(("negative bit index" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1146"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            var _t = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1148"
            return (_t._bit((_i : go.GoUInt)) ^ (1u32 : go.GoUInt) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1151"
        return (@:checkr _x ?? throw "null pointer dereference")._abs._bit((_i : go.GoUInt));
    }
    @:keep
    @:tdfield
    static public function rsh( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.GoUInt):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1119"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            var _t = ((@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _x ?? throw "null pointer dereference")._abs, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
            _t = _t._shr(_t, _n);
            (@:checkr _z ?? throw "null pointer dereference")._abs = _t._add(_t, go._internal.math.big.Big__natone._natOne);
            (@:checkr _z ?? throw "null pointer dereference")._neg = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1125"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._shr((@:checkr _x ?? throw "null pointer dereference")._abs, _n);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1130"
        return _z;
    }
    @:keep
    @:tdfield
    static public function lsh( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.GoUInt):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._shl((@:checkr _x ?? throw "null pointer dereference")._abs, _n);
        (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1114"
        return _z;
    }
    @:keep
    @:tdfield
    static public function modSqrt( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1085"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = go._internal.math.big.Big_jacobi.jacobi(_x, _p);
                    if (__value__ == ((-1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1087"
                        return null;
                        break;
                    } else if (__value__ == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1089"
                        return _z.setInt64((0i64 : go.GoInt64));
                        break;
                    } else if (__value__ == ((1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1091"
                        break;
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1093"
        if (((@:checkr _x ?? throw "null pointer dereference")._neg || (_x.cmp(_p) >= (0 : go.GoInt) : Bool) : Bool)) {
            _x = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).mod(_x, _p);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1097"
        if (((@:checkr _p ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] % (4u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((3u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1100"
            return _z._modSqrt3Mod4Prime(_x, _p);
        } else if (((@:checkr _p ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] % (8u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((5u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1103"
            return _z._modSqrt5Mod8Prime(_x, _p);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1106"
            return _z._modSqrtTonelliShanks(_x, _p);
        };
    }
    @:keep
    @:tdfield
    static public function _modSqrtTonelliShanks( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _s:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1036"
        _s.sub(_p, go._internal.math.big.Big__intone._intOne);
        var _e = (_s._abs._trailingZeroBits() : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1038"
        _s.rsh((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _e);
        var _n:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1042"
        _n.setInt64((2i64 : go.GoInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1043"
        while (go._internal.math.big.Big_jacobi.jacobi((go.Go.setRef(_n, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p) != ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1044"
            _n.add((go.Go.setRef(_n, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), go._internal.math.big.Big__intone._intOne);
        };
        var _y:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _b:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _g:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _t:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1052"
        _y.add((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), go._internal.math.big.Big__intone._intOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1053"
        _y.rsh((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (1u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1054"
        _y.exp(_x, (go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1055"
        _b.exp(_x, (go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1056"
        _g.exp((go.Go.setRef(_n, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
        var _r = (_e : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1058"
        while (true) {
            var _m:go.GoUInt = (0 : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1061"
            _t.set((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1062"
            while (_t.cmp(go._internal.math.big.Big__intone._intOne) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1063"
                _t.mul((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>)).mod((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1064"
                _m++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1067"
            if (_m == ((0u32 : go.GoUInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1068"
                return _z.set((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1071"
            _t.setInt64((0i64 : go.GoInt64)).setBit((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (((_r - _m : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt), (1u32 : go.GoUInt)).exp((go.Go.setRef(_g, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1073"
            _g.mul((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>)).mod((go.Go.setRef(_g, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1074"
            _y.mul((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>)).mod((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1075"
            _b.mul((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_g, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>)).mod((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _p);
            _r = _m;
        };
    }
    @:keep
    @:tdfield
    static public function _modSqrt5Mod8Prime( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _e = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).rsh(_p, (3u32 : go.GoUInt));
        var _tx = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).lsh(_x, (1u32 : go.GoUInt));
        var _alpha = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).exp(_tx, _e, _p);
        var _beta = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).mul(_alpha, _alpha);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1020"
        _beta.mod(_beta, _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1021"
        _beta.mul(_beta, _tx);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1022"
        _beta.mod(_beta, _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1023"
        _beta.sub(_beta, go._internal.math.big.Big__intone._intOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1024"
        _beta.mul(_beta, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1025"
        _beta.mod(_beta, _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1026"
        _beta.mul(_beta, _alpha);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1027"
        _z.mod(_beta, _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1028"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _modSqrt3Mod4Prime( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _e = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).add(_p, go._internal.math.big.Big__intone._intOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1000"
        _e.rsh(_e, (2u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1001"
        _z.exp(_x, _e, _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L1002"
        return _z;
    }
    @:keep
    @:tdfield
    static public function modInverse( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _g:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L904"
        if ((@:checkr _n ?? throw "null pointer dereference")._neg) {
            var _n2:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
            _n = _n2.neg(_n);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L908"
        if ((@:checkr _g ?? throw "null pointer dereference")._neg) {
            var _g2:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
            _g = _g2.mod(_g, _n);
        };
        var _d:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _x:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L913"
        _d.gCD((go.Go.setRef(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), null, _g, _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L916"
        if (_d.cmp(go._internal.math.big.Big__intone._intOne) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L917"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L922"
        if (_x._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L923"
            _z.add((go.Go.setRef(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), _n);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L925"
            _z.set((go.Go.setRef(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L927"
        return _z;
    }
    @:keep
    @:tdfield
    static public function rand( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _rnd:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L888"
        if (((@:checkr _n ?? throw "null pointer dereference")._neg || ((@:checkr _n ?? throw "null pointer dereference")._abs.length == (0 : go.GoInt)) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            (@:checkr _z ?? throw "null pointer dereference")._abs = null;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L891"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._random(_rnd, (@:checkr _n ?? throw "null pointer dereference")._abs, (@:checkr _n ?? throw "null pointer dereference")._abs._bitLen());
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L895"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _lehmerGCD( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var a:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>), b:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>), ua:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>), ub:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        a = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).abs(_a);
        b = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).abs(_b);
        var _extended = (({
            final value = _x;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) || ({
            final value = _y;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L771"
        if (_extended) {
            ua = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).setInt64((1i64 : go.GoInt64));
            ub = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        };
        var _q = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _r = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _s = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _t = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L784"
        if (((@:checkr a ?? throw "null pointer dereference")._abs._cmp((@:checkr b ?? throw "null pointer dereference")._abs) < (0 : go.GoInt) : Bool)) {
            {
                final __tmp__0 = b;
                final __tmp__1 = a;
                a = @:binopAssign __tmp__0;
                b = @:binopAssign __tmp__1;
            };
            {
                final __tmp__0 = ua;
                final __tmp__1 = ub;
                ub = @:binopAssign __tmp__0;
                ua = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L790"
        while ((((@:checkr b ?? throw "null pointer dereference")._abs.length) > (1 : go.GoInt) : Bool)) {
            var __tmp__ = go._internal.math.big.Big__lehmersimulate._lehmerSimulate(a, b), _u0:go._internal.math.big.Big_word.Word = __tmp__._0, _u1:go._internal.math.big.Big_word.Word = __tmp__._1, _v0:go._internal.math.big.Big_word.Word = __tmp__._2, _v1:go._internal.math.big.Big_word.Word = __tmp__._3, _even:Bool = __tmp__._4;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L795"
            if (_v0 != ((0u32 : go._internal.math.big.Big_word.Word))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L799"
                go._internal.math.big.Big__lehmerupdate._lehmerUpdate(a,
b,
_q,
_r,
_s,
_t,
_u0,
_u1,
_v0,
_v1,
_even);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L801"
                if (_extended) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L804"
                    go._internal.math.big.Big__lehmerupdate._lehmerUpdate(ua,
ub,
_q,
_r,
_s,
_t,
_u0,
_u1,
_v0,
_v1,
_even);
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L810"
                go._internal.math.big.Big__euclidupdate._euclidUpdate(a, b, ua, ub, _q, _r, _s, _t, _extended);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L814"
        if ((((@:checkr b ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L816"
            if ((((@:checkr a ?? throw "null pointer dereference")._abs.length) > (1 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L818"
                go._internal.math.big.Big__euclidupdate._euclidUpdate(a, b, ua, ub, _q, _r, _s, _t, _extended);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L820"
            if ((((@:checkr b ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool)) {
                var __tv0 = ((@:checkr a ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] : go._internal.math.big.Big_word.Word), __tv1 = ((@:checkr b ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] : go._internal.math.big.Big_word.Word);
var _bWord = __tv1, _aWord = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L823"
                if (_extended) {
                    var _ua:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _ub:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _va:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _vb:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
                    {
                        final __tmp__0 = (1u32 : go._internal.math.big.Big_word.Word);
                        final __tmp__1 = (0u32 : go._internal.math.big.Big_word.Word);
                        _ua = @:binopAssign __tmp__0;
                        _ub = @:binopAssign __tmp__1;
                    };
                    {
                        final __tmp__0 = (0u32 : go._internal.math.big.Big_word.Word);
                        final __tmp__1 = (1u32 : go._internal.math.big.Big_word.Word);
                        _va = @:binopAssign __tmp__0;
                        _vb = @:binopAssign __tmp__1;
                    };
                    var _even = (true : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L828"
                    while (_bWord != ((0u32 : go._internal.math.big.Big_word.Word))) {
                        var __tv0 = (_aWord / _bWord : go._internal.math.big.Big_word.Word), __tv1 = (_aWord % _bWord : go._internal.math.big.Big_word.Word);
var _r = __tv1, _q = __tv0;
                        {
                            final __tmp__0 = _bWord;
                            final __tmp__1 = _r;
                            _aWord = @:binopAssign __tmp__0;
                            _bWord = @:binopAssign __tmp__1;
                        };
                        {
                            final __tmp__0 = _ub;
                            final __tmp__1 = (_ua + (_q * _ub : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                            _ua = @:binopAssign __tmp__0;
                            _ub = @:binopAssign __tmp__1;
                        };
                        {
                            final __tmp__0 = _vb;
                            final __tmp__1 = (_va + (_q * _vb : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                            _va = @:binopAssign __tmp__0;
                            _vb = @:binopAssign __tmp__1;
                        };
                        _even = !_even;
                    };
                    (@:checkr _t ?? throw "null pointer dereference")._abs = (@:checkr _t ?? throw "null pointer dereference")._abs._setWord(_ua);
                    (@:checkr _s ?? throw "null pointer dereference")._abs = (@:checkr _s ?? throw "null pointer dereference")._abs._setWord(_va);
                    (@:checkr _t ?? throw "null pointer dereference")._neg = !_even;
                    (@:checkr _s ?? throw "null pointer dereference")._neg = _even;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L841"
                    _t.mul(ua, _t);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L842"
                    _s.mul(ub, _s);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L844"
                    ua.add(_t, _s);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L846"
                    while (_bWord != ((0u32 : go._internal.math.big.Big_word.Word))) {
                        {
                            final __tmp__0 = _bWord;
                            final __tmp__1 = (_aWord % _bWord : go._internal.math.big.Big_word.Word);
                            _aWord = @:binopAssign __tmp__0;
                            _bWord = @:binopAssign __tmp__1;
                        };
                    };
                };
                (@:checkr a ?? throw "null pointer dereference")._abs[(0 : go.GoInt)] = _aWord;
            };
        };
        var _negA = ((@:checkr _a ?? throw "null pointer dereference")._neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L854"
        if (({
            final value = _y;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L856"
            if (_y == (_b)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L857"
                b.set(_b);
            } else {
                b = _b;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L862"
            _y.mul(_a, ua);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L863"
            if (_negA) {
                (@:checkr _y ?? throw "null pointer dereference")._neg = !(@:checkr _y ?? throw "null pointer dereference")._neg;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L866"
            _y.sub(a, _y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L867"
            _y.div(_y, b);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L870"
        if (({
            final value = _x;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            {
                var __tmp__ = (ua : go._internal.math.big.Big_int_.Int_)?.__copy__();
                var x = (_x : go._internal.math.big.Big_int_.Int_);
                x._neg = __tmp__?._neg;
                x._abs = __tmp__?._abs;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L872"
            if (_negA) {
                (@:checkr _x ?? throw "null pointer dereference")._neg = !(@:checkr _x ?? throw "null pointer dereference")._neg;
            };
        };
        {
            var __tmp__ = (a : go._internal.math.big.Big_int_.Int_)?.__copy__();
            var x = (_z : go._internal.math.big.Big_int_.Int_);
            x._neg = __tmp__?._neg;
            x._abs = __tmp__?._abs;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L879"
        return _z;
    }
    @:keep
    @:tdfield
    static public function gCD( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L620"
        if ((((@:checkr _a ?? throw "null pointer dereference")._abs.length == (0 : go.GoInt)) || ((@:checkr _b ?? throw "null pointer dereference")._abs.length == (0 : go.GoInt)) : Bool)) {
            var __tv0 = ((@:checkr _a ?? throw "null pointer dereference")._abs.length : go.GoInt), __tv1 = ((@:checkr _b ?? throw "null pointer dereference")._abs.length : go.GoInt), __tv2 = ((@:checkr _a ?? throw "null pointer dereference")._neg : Bool), __tv3 = ((@:checkr _b ?? throw "null pointer dereference")._neg : Bool);
var _negB = __tv3, _negA = __tv2, _lenB = __tv1, _lenA = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L622"
            if (_lenA == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L623"
                _z.set(_b);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L625"
                _z.set(_a);
            };
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L628"
            if (({
                final value = _x;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L629"
                if (_lenA == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L630"
                    _x.setUint64((0i64 : go.GoUInt64));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L632"
                    _x.setUint64((1i64 : go.GoUInt64));
                    (@:checkr _x ?? throw "null pointer dereference")._neg = _negA;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L636"
            if (({
                final value = _y;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L637"
                if (_lenB == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L638"
                    _y.setUint64((0i64 : go.GoUInt64));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L640"
                    _y.setUint64((1i64 : go.GoUInt64));
                    (@:checkr _y ?? throw "null pointer dereference")._neg = _negB;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L644"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L647"
        return _z._lehmerGCD(_x, _y, _a, _b);
    }
    @:keep
    @:tdfield
    static public function _exp( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>, _slow:Bool):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _xWords = ((@:checkr _x ?? throw "null pointer dereference")._abs : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L576"
        if ((@:checkr _y ?? throw "null pointer dereference")._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L577"
            if ((({
                final value = _m;
                (value == null || (value : Dynamic).__nil__);
            }) || ((@:checkr _m ?? throw "null pointer dereference")._abs.length == (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L578"
                return _z.setInt64((1i64 : go.GoInt64));
            };
            var _inverse = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).modInverse(_x, _m);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L582"
            if (({
                final value = _inverse;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L583"
                return null;
            };
            _xWords = (@:checkr _inverse ?? throw "null pointer dereference")._abs;
        };
        var _yWords = ((@:checkr _y ?? throw "null pointer dereference")._abs : go._internal.math.big.Big_t_nat.T_nat);
        var _mWords:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L590"
        if (({
            final value = _m;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L591"
            if (((_z == _m) || go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._abs, (@:checkr _m ?? throw "null pointer dereference")._abs) : Bool)) {
                _m = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(_m);
            };
            _mWords = (@:checkr _m ?? throw "null pointer dereference")._abs;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._expNN(_xWords, _yWords, _mWords, _slow);
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && (@:checkr _x ?? throw "null pointer dereference")._neg : Bool) && ((_yWords.length) > (0 : go.GoInt) : Bool) : Bool) && ((_yWords[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == (1u32 : go._internal.math.big.Big_word.Word)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L599"
        if (((@:checkr _z ?? throw "null pointer dereference")._neg && ((_mWords.length) > (0 : go.GoInt) : Bool) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sub(_mWords, (@:checkr _z ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L605"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _expSlow( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L570"
        return _z._exp(_x, _y, _m, true);
    }
    @:keep
    @:tdfield
    static public function exp( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L566"
        return _z._exp(_x, _y, _m, false);
    }
    @:keep
    @:tdfield
    static public function trailingZeroBits( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoUInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L556"
        return (@:checkr _x ?? throw "null pointer dereference")._abs._trailingZeroBits();
    }
    @:keep
    @:tdfield
    static public function bitLen( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L550"
        return (@:checkr _x ?? throw "null pointer dereference")._abs._bitLen();
    }
    @:keep
    @:tdfield
    static public function fillBytes( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L537"
        if (_buf != null) for (_i => _ in _buf) {
            _buf[(_i : go.GoInt)] = (0 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L540"
        (@:checkr _x ?? throw "null pointer dereference")._abs._bytes(_buf);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L541"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function bytes( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        var _buf = (new go.Slice<go.GoUInt8>((((@:checkr _x ?? throw "null pointer dereference")._abs.length) * (4 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L528"
        return (_buf.__slice__((@:checkr _x ?? throw "null pointer dereference")._abs._bytes(_buf)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function setBytes( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _buf:go.Slice<go.GoUInt8>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._setBytes(_buf);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L517"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _setFromScanner( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : Bool; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L502"
        {
            var __tmp__ = _z._scan(_r, _base), __7:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._0, __8:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L503"
                return { _0 : null, _1 : false };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L506"
        {
            var __tmp__ = _r.readByte(), __9:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L507"
                return { _0 : null, _1 : false };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L509"
        return { _0 : _z, _1 : true };
    }
    @:keep
    @:tdfield
    static public function setString( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _s:go.GoString, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : Bool; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L496"
        return _z._setFromScanner(go.Go.asInterface(go._internal.strings.Strings_newreader.newReader(_s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })), _base);
    }
    @:keep
    @:tdfield
    static public function float64( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.GoFloat64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        var _n = ((@:checkr _x ?? throw "null pointer dereference")._abs._bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L457"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L458"
            return { _0 : (0 : go.GoFloat64), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L462"
        if (((_n <= (53 : go.GoInt) : Bool) || ((_n < (64 : go.GoInt) : Bool) && ((_n - ((@:checkr _x ?? throw "null pointer dereference")._abs._trailingZeroBits() : go.GoInt) : go.GoInt) <= (53 : go.GoInt) : Bool) : Bool) : Bool)) {
            var _f = (go._internal.math.big.Big__low64._low64((@:checkr _x ?? throw "null pointer dereference")._abs) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L464"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                _f = -_f;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L467"
            return { _0 : _f, _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L470"
        return (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>).setInt(_x).float64();
    }
    @:keep
    @:tdfield
    static public function isUint64( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L450"
        return (!(@:checkr _x ?? throw "null pointer dereference")._neg && (((@:checkr _x ?? throw "null pointer dereference")._abs.length) <= (2 : go.GoInt) : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function isInt64( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L441"
        if ((((@:checkr _x ?? throw "null pointer dereference")._abs.length) <= (2 : go.GoInt) : Bool)) {
            var _w = (go._internal.math.big.Big__low64._low64((@:checkr _x ?? throw "null pointer dereference")._abs) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L443"
            return ((_w >= (0i64 : go.GoInt64) : Bool) || ((@:checkr _x ?? throw "null pointer dereference")._neg && _w == (-_w) : Bool) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L445"
        return false;
    }
    @:keep
    @:tdfield
    static public function uint64( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoUInt64 {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L436"
        return go._internal.math.big.Big__low64._low64((@:checkr _x ?? throw "null pointer dereference")._abs);
    }
    @:keep
    @:tdfield
    static public function int64( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt64 {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        var _v = (go._internal.math.big.Big__low64._low64((@:checkr _x ?? throw "null pointer dereference")._abs) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L427"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _v = -_v;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L430"
        return _v;
    }
    @:keep
    @:tdfield
    static public function cmpAbs( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L400"
        return (@:checkr _x ?? throw "null pointer dereference")._abs._cmp((@:checkr _y ?? throw "null pointer dereference")._abs);
    }
    @:keep
    @:tdfield
    static public function cmp( _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        var _r = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L378"
        if (_x == (_y)) {} else if ((@:checkr _x ?? throw "null pointer dereference")._neg == ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            _r = (@:checkr _x ?? throw "null pointer dereference")._abs._cmp((@:checkr _y ?? throw "null pointer dereference")._abs);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L383"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                _r = -_r;
            };
        } else if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _r = (-1 : go.GoInt);
        } else {
            _r = (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L391"
        return _r;
    }
    @:keep
    @:tdfield
    static public function divMod( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _y0 = _y;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L352"
        if (((_z == _y) || go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs) : Bool)) {
            _y0 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(_y);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L355"
        _z.quoRem(_x, _y, _m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L356"
        if ((@:checkr _m ?? throw "null pointer dereference")._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L357"
            if ((@:checkr _y0 ?? throw "null pointer dereference")._neg) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L358"
                _z.add(_z, go._internal.math.big.Big__intone._intOne);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L359"
                _m.sub(_m, _y0);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L361"
                _z.sub(_z, go._internal.math.big.Big__intone._intOne);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L362"
                _m.add(_m, _y0);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L365"
        return { _0 : _z, _1 : _m };
    }
    @:keep
    @:tdfield
    static public function mod( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _y0 = _y;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L321"
        if (((_z == _y) || go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs) : Bool)) {
            _y0 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(_y);
        };
        var _q:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L325"
        _q.quoRem(_x, _y, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L326"
        if ((@:checkr _z ?? throw "null pointer dereference")._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L327"
            if ((@:checkr _y0 ?? throw "null pointer dereference")._neg) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L328"
                _z.sub(_z, _y0);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L330"
                _z.add(_z, _y0);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L333"
        return _z;
    }
    @:keep
    @:tdfield
    static public function div( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _y_neg = ((@:checkr _y ?? throw "null pointer dereference")._neg : Bool);
        var _r:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L305"
        _z.quoRem(_x, _y, (go.Go.setRef(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L306"
        if (_r._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L307"
            if (_y_neg) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L308"
                _z.add(_z, go._internal.math.big.Big__intone._intOne);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L310"
                _z.sub(_z, go._internal.math.big.Big__intone._intOne);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L313"
        return _z;
    }
    @:keep
    @:tdfield
    static public function quoRem( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _r:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._abs._div((@:checkr _r ?? throw "null pointer dereference")._abs, (@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._abs = @:tmpset0 __tmp__._0;
            (@:checkr _r ?? throw "null pointer dereference")._abs = @:tmpset0 __tmp__._1;
        };
        {
            final __tmp__0 = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._neg != (@:checkr _y ?? throw "null pointer dereference")._neg) : Bool);
            final __tmp__1 = ((((@:checkr _r ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && (@:checkr _x ?? throw "null pointer dereference")._neg : Bool);
            (@:checkr _z ?? throw "null pointer dereference")._neg = @:binopAssign __tmp__0;
            (@:checkr _r ?? throw "null pointer dereference")._neg = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L296"
        return { _0 : _z, _1 : _r };
    }
    @:keep
    @:tdfield
    static public function rem( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        {
            var __tmp__ = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._div((@:checkr _z ?? throw "null pointer dereference")._abs, (@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._abs = @:tmpset0 __tmp__._1;
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && (@:checkr _x ?? throw "null pointer dereference")._neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L279"
        return _z;
    }
    @:keep
    @:tdfield
    static public function quo( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._abs._div(null, (@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._abs = @:tmpset0 __tmp__._0;
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._neg != (@:checkr _y ?? throw "null pointer dereference")._neg) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L270"
        return _z;
    }
    @:keep
    @:tdfield
    static public function binomial( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.GoInt64, _k:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L224"
        if ((_k > _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L225"
            return _z.setInt64((0i64 : go.GoInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L228"
        if ((_k > (_n - _k : go.GoInt64) : Bool)) {
            _k = (_n - _k : go.GoInt64);
        };
        var n:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), k:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _i:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _t:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L253"
        n.setInt64(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L254"
        k.setInt64(_k);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L255"
        _z.set(go._internal.math.big.Big__intone._intOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L256"
        while ((_i.cmp((go.Go.setRef(k, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>)) < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L257"
            _z.mul(_z, _t.sub((go.Go.setRef(n, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_i, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L258"
            _i.add((go.Go.setRef(_i, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), go._internal.math.big.Big__intone._intOne);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L259"
            _z.quo(_z, (go.Go.setRef(_i, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L261"
        return _z;
    }
    @:keep
    @:tdfield
    static public function mulRange( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _a:go.GoInt64, _b:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L203"
        if ((_a > _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L205"
            return _z.setInt64((1i64 : go.GoInt64));
        } else if (((_a <= (0i64 : go.GoInt64) : Bool) && (_b >= (0i64 : go.GoInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L207"
            return _z.setInt64((0i64 : go.GoInt64));
        };
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L212"
        if ((_a < (0i64 : go.GoInt64) : Bool)) {
            _neg = (((_b - _a : go.GoInt64)) & (1i64 : go.GoInt64) : go.GoInt64) == ((0i64 : go.GoInt64));
            {
                final __tmp__0 = -_b;
                final __tmp__1 = -_a;
                _a = @:binopAssign __tmp__0;
                _b = @:binopAssign __tmp__1;
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._mulRange((_a : go.GoUInt64), (_b : go.GoUInt64));
        (@:checkr _z ?? throw "null pointer dereference")._neg = _neg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L219"
        return _z;
    }
    @:keep
    @:tdfield
    static public function mul( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L189"
        if (_x == (_y)) {
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sqr((@:checkr _x ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L192"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._mul((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._neg != (@:checkr _y ?? throw "null pointer dereference")._neg) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L196"
        return _z;
    }
    @:keep
    @:tdfield
    static public function sub( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _neg = ((@:checkr _x ?? throw "null pointer dereference")._neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L165"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg != ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L172"
            if (((@:checkr _x ?? throw "null pointer dereference")._abs._cmp((@:checkr _y ?? throw "null pointer dereference")._abs) >= (0 : go.GoInt) : Bool)) {
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            } else {
                _neg = !_neg;
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _y ?? throw "null pointer dereference")._abs, (@:checkr _x ?? throw "null pointer dereference")._abs);
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && _neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L180"
        return _z;
    }
    @:keep
    @:tdfield
    static public function add( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _neg = ((@:checkr _x ?? throw "null pointer dereference")._neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L144"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg == ((@:checkr _y ?? throw "null pointer dereference")._neg)) {
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._add((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L151"
            if (((@:checkr _x ?? throw "null pointer dereference")._abs._cmp((@:checkr _y ?? throw "null pointer dereference")._abs) >= (0 : go.GoInt) : Bool)) {
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _x ?? throw "null pointer dereference")._abs, (@:checkr _y ?? throw "null pointer dereference")._abs);
            } else {
                _neg = !_neg;
                (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._sub((@:checkr _y ?? throw "null pointer dereference")._abs, (@:checkr _x ?? throw "null pointer dereference")._abs);
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && _neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L159"
        return _z;
    }
    @:keep
    @:tdfield
    static public function neg( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L136"
        _z.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._neg = ((((@:checkr _z ?? throw "null pointer dereference")._abs.length) > (0 : go.GoInt) : Bool) && !(@:checkr _z ?? throw "null pointer dereference")._neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L138"
        return _z;
    }
    @:keep
    @:tdfield
    static public function abs( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L129"
        _z.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L131"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setBits( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _abs:go.Slice<go._internal.math.big.Big_word.Word>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._abs = (_abs : go._internal.math.big.Big_t_nat.T_nat)._norm();
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L124"
        return _z;
    }
    @:keep
    @:tdfield
    static public function bits( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Slice<go._internal.math.big.Big_word.Word> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L113"
        return (@:checkr _x ?? throw "null pointer dereference")._abs;
    }
    @:keep
    @:tdfield
    static public function set( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L97"
        if (_z != (_x)) {
            (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._set((@:checkr _x ?? throw "null pointer dereference")._abs);
            (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L101"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setUint64( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.GoUInt64):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._setUint64(_x);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L74"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setInt64( _z:go.Ref<go._internal.math.big.Big_int_.Int_>, _x:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_int_.Int_> = _z;
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L61"
        if ((_x < (0i64 : go.GoInt64) : Bool)) {
            _neg = true;
            _x = -_x;
        };
        (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._setUint64((_x : go.GoUInt64));
        (@:checkr _z ?? throw "null pointer dereference")._neg = _neg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L67"
        return _z;
    }
    @:keep
    @:tdfield
    static public function sign( _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_int_.Int_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L49"
        if (((@:checkr _x ?? throw "null pointer dereference")._abs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L50"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L52"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L53"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L55"
        return (1 : go.GoInt);
    }
}
