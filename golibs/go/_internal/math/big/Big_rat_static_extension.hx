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
@:keep @:allow(go._internal.math.big.Big.Rat_asInterface) class Rat_static_extension {
    @:keep
    @:tdfield
    static public function unmarshalText( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L82"
        {
            var __tmp__ = _z.setString((_text : go.GoString)?.__copy__()), __7:go.Ref<go._internal.math.big.Big_rat.Rat> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L83"
                return go._internal.fmt.Fmt_errorf.errorf(("math/big: cannot unmarshal %q into a *big.Rat" : go.GoString), new go.AnyInterface(_text, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L85"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalText( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        var _text = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L73"
        if (_x.isInt()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L74"
            return ({
                @:explicitConversion final __tmp__ = (@:checkr _x ?? throw "null pointer dereference")._a.marshalText();
                { _0 : __tmp__._0, _1 : __tmp__._1 };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L76"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _x._marshal(), _1 : (null : go.Error) };
            _text = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function gobDecode( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _buf:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L44"
        if ((_buf.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.math.big.Big_rat.Rat() : go._internal.math.big.Big_rat.Rat);
                var x = (_z : go._internal.math.big.Big_rat.Rat);
                x._a = __tmp__?._a;
                x._b = __tmp__?._b;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L47"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L49"
        if (((_buf.length) < (5 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L50"
            return go._internal.errors.Errors_new_.new_(("Rat.GobDecode: buffer too small" : go.GoString));
        };
        var _b = (_buf[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L53"
        if ((_b >> (1i64 : go.GoUInt64) : go.GoUInt8) != ((1 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L54"
            return go._internal.fmt.Fmt_errorf.errorf(("Rat.GobDecode: encoding version %d not supported" : go.GoString), new go.AnyInterface((_b >> (1i64 : go.GoUInt64) : go.GoUInt8), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))));
        };
        {};
        var _ln = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_buf.__slice__((1 : go.GoInt), (5 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L58"
        if (((_ln : go.GoUInt64) > (2147483642i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L59"
            return go._internal.errors.Errors_new_.new_(("Rat.GobDecode: invalid length" : go.GoString));
        };
        var _i = ((5 : go.GoInt) + (_ln : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L62"
        if (((_buf.length) < _i : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L63"
            return go._internal.errors.Errors_new_.new_(("Rat.GobDecode: buffer too small" : go.GoString));
        };
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = (_b & (1 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._setBytes((_buf.__slice__((5 : go.GoInt), _i) : go.Slice<go.GoUInt8>));
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setBytes((_buf.__slice__(_i) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L68"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function gobEncode( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L21"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L22"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        var _buf = (new go.Slice<go.GoUInt8>(((5 : go.GoInt) + (((((@:checkr _x ?? throw "null pointer dereference")._a._abs.length) + ((@:checkr _x ?? throw "null pointer dereference")._b._abs.length) : go.GoInt)) * (4 : go.GoInt) : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _i = ((@:checkr _x ?? throw "null pointer dereference")._b._abs._bytes(_buf) : go.GoInt);
        var _j = ((@:checkr _x ?? throw "null pointer dereference")._a._abs._bytes((_buf.__slice__(0, _i) : go.Slice<go.GoUInt8>)) : go.GoInt);
        var _n = (_i - _j : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L28"
        if (((_n : go.GoUInt32) : go.GoInt) != (_n)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L30"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("Rat.GobEncode: numerator too large" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L32"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_buf.__slice__((_j - (4 : go.GoInt) : go.GoInt), _j) : go.Slice<go.GoUInt8>), (_n : go.GoUInt32));
        _j = (_j - ((5 : go.GoInt)) : go.GoInt);
        var _b = (2 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L35"
        if ((@:checkr _x ?? throw "null pointer dereference")._a._neg) {
            _b = (_b | ((1 : go.GoUInt8)) : go.GoUInt8);
        };
        _buf[(_j : go.GoInt)] = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratmarsh.go#L39"
        return { _0 : (_buf.__slice__(_j) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function floatString( _x:go.Ref<go._internal.math.big.Big_rat.Rat>, _prec:go.GoInt):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L333"
        if (_x.isInt()) {
            _buf = (@:checkr _x ?? throw "null pointer dereference")._a.append(_buf, (10 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L335"
            if ((_prec > (0 : go.GoInt) : Bool)) {
                _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L337"
                {
                    var _i = (_prec : go.GoInt);
                    while ((_i > (0 : go.GoInt) : Bool)) {
                        _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                        _i--;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L341"
            return (_buf : go.GoString)?.__copy__();
        };
        var __tmp__ = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._div((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), (@:checkr _x ?? throw "null pointer dereference")._a._abs, (@:checkr _x ?? throw "null pointer dereference")._b._abs), _q:go._internal.math.big.Big_t_nat.T_nat = __tmp__._0, _r:go._internal.math.big.Big_t_nat.T_nat = __tmp__._1;
        var _p = (go._internal.math.big.Big__natone._natOne : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L348"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _p = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._expNN(go._internal.math.big.Big__natten._natTen, (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setUint64((_prec : go.GoUInt64)), null, false);
        };
        _r = _r._mul(_r, _p);
        var __tmp__ = _r._div((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _r, (@:checkr _x ?? throw "null pointer dereference")._b._abs), _r:go._internal.math.big.Big_t_nat.T_nat = __tmp__._0, _r2:go._internal.math.big.Big_t_nat.T_nat = __tmp__._1;
        _r2 = _r2._add(_r2, _r2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L357"
        if (((@:checkr _x ?? throw "null pointer dereference")._b._abs._cmp(_r2) <= (0 : go.GoInt) : Bool)) {
            _r = _r._add(_r, go._internal.math.big.Big__natone._natOne);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L359"
            if ((_r._cmp(_p) >= (0 : go.GoInt) : Bool)) {
                _q = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._add(_q, go._internal.math.big.Big__natone._natOne);
                _r = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub(_r, _p);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L365"
        if ((@:checkr _x ?? throw "null pointer dereference")._a._neg) {
            _buf = (_buf.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        _buf = (_buf.__append__(...(_q._utoa((10 : go.GoInt)) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L370"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            var _rs = _r._utoa((10 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L373"
            {
                var _i = (_prec - (_rs.length) : go.GoInt);
                while ((_i > (0 : go.GoInt) : Bool)) {
                    _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _i--;
                };
            };
            _buf = (_buf.__append__(...(_rs : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L379"
        return (_buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function ratString( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L321"
        if (_x.isInt()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L322"
            return ((@:checkr _x ?? throw "null pointer dereference")._a.string() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L324"
        return (_x.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _marshal( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        _buf = (@:checkr _x ?? throw "null pointer dereference")._a.append(_buf, (10 : go.GoInt));
        _buf = (_buf.__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L310"
        if (((@:checkr _x ?? throw "null pointer dereference")._b._abs.length) != ((0 : go.GoInt))) {
            _buf = (@:checkr _x ?? throw "null pointer dereference")._b.append(_buf, (10 : go.GoInt));
        } else {
            _buf = (_buf.__append__((49 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L315"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function string( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L302"
        return (_x._marshal() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function setString( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _s:go.GoString):{ var _0 : go.Ref<go._internal.math.big.Big_rat.Rat>; var _1 : Bool; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L59"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L60"
            return { _0 : null, _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L65"
        {
            var _sep = (go._internal.strings.Strings_index.index(_s?.__copy__(), ("/" : go.GoString)) : go.GoInt);
            if ((_sep >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L66"
                {
                    var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._a.setString((_s.__slice__(0, _sep) : go.GoString)?.__copy__(), (0 : go.GoInt)), __7:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L67"
                        return { _0 : null, _1 : false };
                    };
                };
                var _r = go._internal.strings.Strings_newreader.newReader((_s.__slice__((_sep + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__());
                var _err:go.Error = (null : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L71"
                {
                    {
                        var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._b._abs._scan(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })), (0 : go.GoInt), false);
                        (@:checkr _z ?? throw "null pointer dereference")._b._abs = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._3;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L72"
                        return { _0 : null, _1 : false };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L75"
                {
                    {
                        var __tmp__ = _r.readByte();
                        _err = @:tmpset0 __tmp__._1;
                    };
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
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L76"
                        return { _0 : null, _1 : false };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L78"
                if (((@:checkr _z ?? throw "null pointer dereference")._b._abs.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L79"
                    return { _0 : null, _1 : false };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L81"
                return { _0 : _z._norm(), _1 : true };
            };
        };
        var _r = go._internal.strings.Strings_newreader.newReader(_s?.__copy__());
        var __tmp__ = go._internal.math.big.Big__scansign._scanSign(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader }))), _neg:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L89"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L90"
            return { _0 : null, _1 : false };
        };
        var _base:go.GoInt = (0 : go.GoInt);
        var _fcount:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._a._abs._scan(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })), (0 : go.GoInt), true);
            (@:checkr _z ?? throw "null pointer dereference")._a._abs = @:tmpset0 __tmp__._0;
            _base = @:tmpset0 __tmp__._1;
            _fcount = @:tmpset0 __tmp__._2;
            _err = @:tmpset0 __tmp__._3;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L97"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L98"
            return { _0 : null, _1 : false };
        };
        var _exp:go.GoInt64 = (0 : go.GoInt64);
        var _ebase:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = go._internal.math.big.Big__scanexponent._scanExponent(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })), true, true);
            _exp = @:tmpset0 __tmp__._0;
            _ebase = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L105"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L106"
            return { _0 : null, _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L110"
        {
            {
                var __tmp__ = _r.readByte();
                _err = @:tmpset0 __tmp__._1;
            };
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L111"
                return { _0 : null, _1 : false };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L115"
        if (((@:checkr _z ?? throw "null pointer dereference")._a._abs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L116"
            return { _0 : _z._norm(), _1 : true };
        };
        var _exp2:go.GoInt64 = (0 : go.GoInt64), _exp5:go.GoInt64 = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L133"
        if ((_fcount < (0 : go.GoInt) : Bool)) {
            var _d = (_fcount : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L138"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = _base;
                        if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (10 : go.GoInt)))) {
                            _exp5 = _d;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L141"
                            @:fallthrough {
                                __switchIndex__ = 1;
                                __run__ = true;
                                continue;
                            };
                            break;
                        } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (2 : go.GoInt)))) {
                            _exp2 = _d;
                            break;
                            break;
                        } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (8 : go.GoInt)))) {
                            _exp2 = (_d * (3i64 : go.GoInt64) : go.GoInt64);
                            break;
                            break;
                        } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (__value__ == (16 : go.GoInt)))) {
                            _exp2 = (_d * (4i64 : go.GoInt64) : go.GoInt64);
                            break;
                            break;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L149"
                            throw new go.AnyInterface(("unexpected mantissa base" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                            break;
                        };
                    };
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L155"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _ebase;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (10 : go.GoInt)))) {
                        _exp5 = (_exp5 + (_exp) : go.GoInt64);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L158"
                        @:fallthrough {
                            __switchIndex__ = 1;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (2 : go.GoInt)))) {
                        _exp2 = (_exp2 + (_exp) : go.GoInt64);
                        break;
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L162"
                        throw new go.AnyInterface(("unexpected exponent base" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L168"
        if (_exp5 != ((0i64 : go.GoInt64))) {
            var _n = (_exp5 : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L170"
            if ((_n < (0i64 : go.GoInt64) : Bool)) {
                _n = -_n;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L172"
                if ((_n < (0i64 : go.GoInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L175"
                    return { _0 : null, _1 : false };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L178"
            if ((_n > (1000000i64 : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L179"
                return { _0 : null, _1 : false };
            };
            var _pow5 = ((@:checkr _z ?? throw "null pointer dereference")._b._abs._expNN(go._internal.math.big.Big__natfive._natFive, (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord((_n : go._internal.math.big.Big_word.Word)), null, false) : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L182"
            if ((_exp5 > (0i64 : go.GoInt64) : Bool)) {
                (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._mul((@:checkr _z ?? throw "null pointer dereference")._a._abs, _pow5);
                (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._b._abs = _pow5;
            };
        } else {
            (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L193"
        if (((_exp2 < (-10000000i64 : go.GoInt64) : Bool) || (_exp2 > (10000000i64 : go.GoInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L194"
            return { _0 : null, _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L196"
        if ((_exp2 > (0i64 : go.GoInt64) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._shl((@:checkr _z ?? throw "null pointer dereference")._a._abs, (_exp2 : go.GoUInt));
        } else if ((_exp2 < (0i64 : go.GoInt64) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._shl((@:checkr _z ?? throw "null pointer dereference")._b._abs, (-_exp2 : go.GoUInt));
        };
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = (_neg && (((@:checkr _z ?? throw "null pointer dereference")._a._abs.length) > (0 : go.GoInt) : Bool) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L204"
        return { _0 : _z._norm(), _1 : true };
    }
    @:keep
    @:tdfield
    static public function scan( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _s:go._internal.fmt.Fmt_scanstate.ScanState, _ch:go.GoInt32):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        var __tmp__ = _s.token(true, go._internal.math.big.Big__rattok._ratTok), _tok:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L28"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L29"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L31"
        if (!go._internal.strings.Strings_containsrune.containsRune(("efgEFGv" : go.GoString), _ch)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L32"
            return go._internal.errors.Errors_new_.new_(("Rat.Scan: invalid verb" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L34"
        {
            var __tmp__ = _z.setString((_tok : go.GoString)?.__copy__()), __7:go.Ref<go._internal.math.big.Big_rat.Rat> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L35"
                return go._internal.errors.Errors_new_.new_(("Rat.Scan: invalid syntax" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L37"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function quo( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L532"
        if (((@:checkr _y ?? throw "null pointer dereference")._a._abs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L533"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _a:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _b:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L536"
        _a._scaleDenom((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L537"
        _b._scaleDenom((go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _x ?? throw "null pointer dereference")._b._abs);
        (@:checkr _z ?? throw "null pointer dereference")._a._abs = _a._abs;
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = _b._abs;
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = _a._neg != (_b._neg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L541"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function mul( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L513"
        if (_x == (_y)) {
            (@:checkr _z ?? throw "null pointer dereference")._a._neg = false;
            (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._sqr((@:checkr _x ?? throw "null pointer dereference")._a._abs);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L517"
            if (((@:checkr _x ?? throw "null pointer dereference")._b._abs.length) == ((0 : go.GoInt))) {
                (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._sqr((@:checkr _x ?? throw "null pointer dereference")._b._abs);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L522"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L524"
        (@:checkr _z ?? throw "null pointer dereference")._a.mul((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = go._internal.math.big.Big__muldenom._mulDenom((@:checkr _z ?? throw "null pointer dereference")._b._abs, (@:checkr _x ?? throw "null pointer dereference")._b._abs, (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L526"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function sub( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        var _a1:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _a2:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L504"
        _a1._scaleDenom((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L505"
        _a2._scaleDenom((go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _x ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L506"
        (@:checkr _z ?? throw "null pointer dereference")._a.sub((go.Go.setRef(_a1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_a2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = go._internal.math.big.Big__muldenom._mulDenom((@:checkr _z ?? throw "null pointer dereference")._b._abs, (@:checkr _x ?? throw "null pointer dereference")._b._abs, (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L508"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function add( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        var _a1:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _a2:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L494"
        _a1._scaleDenom((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L495"
        _a2._scaleDenom((go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _x ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L496"
        (@:checkr _z ?? throw "null pointer dereference")._a.add((go.Go.setRef(_a1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(_a2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = go._internal.math.big.Big__muldenom._mulDenom((@:checkr _z ?? throw "null pointer dereference")._b._abs, (@:checkr _x ?? throw "null pointer dereference")._b._abs, (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L498"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function cmp( _x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        var _a:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_), _b:go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L486"
        _a._scaleDenom((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _y ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L487"
        _b._scaleDenom((go.Go.setRef((@:checkr _y ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (@:checkr _x ?? throw "null pointer dereference")._b._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L488"
        return _a.cmp((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
    }
    @:keep
    @:tdfield
    static public function _norm( _z:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L431"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                if (__switchIndex__ == 0 || (__switchIndex__ == -1 && ((@:checkr _z ?? throw "null pointer dereference")._a._abs.length == (0 : go.GoInt)))) {
                    (@:checkr _z ?? throw "null pointer dereference")._a._neg = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L435"
                    @:fallthrough {
                        __switchIndex__ = 1;
                        __run__ = true;
                        continue;
                    };
                    break;
                } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && ((@:checkr _z ?? throw "null pointer dereference")._b._abs.length == (0 : go.GoInt)))) {
                    (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
                    break;
                    break;
                } else {
                    var _neg = ((@:checkr _z ?? throw "null pointer dereference")._a._neg : Bool);
                    (@:checkr _z ?? throw "null pointer dereference")._a._neg = false;
                    (@:checkr _z ?? throw "null pointer dereference")._b._neg = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L444"
                    {
                        var _f = go._internal.math.big.Big_newint.newInt((0i64 : go.GoInt64))._lehmerGCD(null, null, (go.Go.setRef((@:checkr _z ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef((@:checkr _z ?? throw "null pointer dereference")._b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
                        if (_f.cmp(go._internal.math.big.Big__intone._intOne) != ((0 : go.GoInt))) {
                            {
                                var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._a._abs._div(null, (@:checkr _z ?? throw "null pointer dereference")._a._abs, (@:checkr _f ?? throw "null pointer dereference")._abs);
                                (@:checkr _z ?? throw "null pointer dereference")._a._abs = @:tmpset0 __tmp__._0;
                            };
                            {
                                var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._b._abs._div(null, (@:checkr _z ?? throw "null pointer dereference")._b._abs, (@:checkr _f ?? throw "null pointer dereference")._abs);
                                (@:checkr _z ?? throw "null pointer dereference")._b._abs = @:tmpset0 __tmp__._0;
                            };
                        };
                    };
                    (@:checkr _z ?? throw "null pointer dereference")._a._neg = _neg;
                    break;
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L450"
        return _z;
    }
    @:keep
    @:tdfield
    static public function denom( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L421"
        if (((@:checkr _x ?? throw "null pointer dereference")._b._abs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L425"
            return (go.Go.setRef(({ _abs : (new go.Slice<go._internal.math.big.Big_word.Word>(1, 1, ...[(1u32 : go._internal.math.big.Big_word.Word)]).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat) } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L427"
        return (go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
    }
    @:keep
    @:tdfield
    static public function num( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L409"
        return (go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
    }
    @:keep
    @:tdfield
    static public function isInt( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L401"
        return (((@:checkr _x ?? throw "null pointer dereference")._b._abs.length == (0 : go.GoInt)) || ((@:checkr _x ?? throw "null pointer dereference")._b._abs._cmp(go._internal.math.big.Big__natone._natOne) == (0 : go.GoInt)) : Bool);
    }
    @:keep
    @:tdfield
    static public function sign( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L396"
        return (@:checkr _x ?? throw "null pointer dereference")._a.sign();
    }
    @:keep
    @:tdfield
    static public function inv( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L382"
        if (((@:checkr _x ?? throw "null pointer dereference")._a._abs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L383"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L385"
        _z.set(_x);
        {
            final __tmp__0 = (@:checkr _z ?? throw "null pointer dereference")._b._abs;
            final __tmp__1 = (@:checkr _z ?? throw "null pointer dereference")._a._abs;
            (@:checkr _z ?? throw "null pointer dereference")._a._abs = @:binopAssign __tmp__0;
            (@:checkr _z ?? throw "null pointer dereference")._b._abs = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L387"
        return _z;
    }
    @:keep
    @:tdfield
    static public function neg( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L374"
        _z.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = ((((@:checkr _z ?? throw "null pointer dereference")._a._abs.length) > (0 : go.GoInt) : Bool) && !(@:checkr _z ?? throw "null pointer dereference")._a._neg : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L376"
        return _z;
    }
    @:keep
    @:tdfield
    static public function abs( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L367"
        _z.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L369"
        return _z;
    }
    @:keep
    @:tdfield
    static public function set( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L355"
        if (_z != (_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L356"
            (@:checkr _z ?? throw "null pointer dereference")._a.set((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L357"
            (@:checkr _z ?? throw "null pointer dereference")._b.set((go.Go.setRef((@:checkr _x ?? throw "null pointer dereference")._b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L359"
        if (((@:checkr _z ?? throw "null pointer dereference")._b._abs.length) == ((0 : go.GoInt))) {
            (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L362"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setUint64( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.GoUInt64):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L348"
        (@:checkr _z ?? throw "null pointer dereference")._a.setUint64(_x);
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L350"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setInt64( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.GoInt64):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L341"
        (@:checkr _z ?? throw "null pointer dereference")._a.setInt64(_x);
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L343"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setInt( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L334"
        (@:checkr _z ?? throw "null pointer dereference")._a.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setWord((1u32 : go._internal.math.big.Big_word.Word));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L336"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setFrac64( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _a:go.GoInt64, _b:go.GoInt64):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L320"
        if (_b == ((0i64 : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L321"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L323"
        (@:checkr _z ?? throw "null pointer dereference")._a.setInt64(_a);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L324"
        if ((_b < (0i64 : go.GoInt64) : Bool)) {
            _b = -_b;
            (@:checkr _z ?? throw "null pointer dereference")._a._neg = !(@:checkr _z ?? throw "null pointer dereference")._a._neg;
        };
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._setUint64((_b : go.GoUInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L329"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function setFrac( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = (@:checkr _a ?? throw "null pointer dereference")._neg != ((@:checkr _b ?? throw "null pointer dereference")._neg);
        var _babs = ((@:checkr _b ?? throw "null pointer dereference")._abs : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L306"
        if ((_babs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L307"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L309"
        if ((((go.Go.setRef((@:checkr _z ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>) == _b) || go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._a._abs, _babs) : Bool)) {
            _babs = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._set(_babs);
        };
        (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._set((@:checkr _a ?? throw "null pointer dereference")._abs);
        (@:checkr _z ?? throw "null pointer dereference")._b._abs = (@:checkr _z ?? throw "null pointer dereference")._b._abs._set(_babs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L314"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function float64( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):{ var _0 : go.GoFloat64; var _1 : Bool; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        var _f = (0 : go.GoFloat64), _exact = false;
        var _b = ((@:checkr _x ?? throw "null pointer dereference")._b._abs : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L291"
        if ((_b.length) == ((0 : go.GoInt))) {
            _b = go._internal.math.big.Big__natone._natOne;
        };
        {
            var __tmp__ = go._internal.math.big.Big__quottofloat64._quotToFloat64((@:checkr _x ?? throw "null pointer dereference")._a._abs, _b);
            _f = @:tmpset0 __tmp__._0;
            _exact = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L295"
        if ((@:checkr _x ?? throw "null pointer dereference")._a._neg) {
            _f = -_f;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L298"
        return { _0 : _f, _1 : _exact };
    }
    @:keep
    @:tdfield
    static public function float32( _x:go.Ref<go._internal.math.big.Big_rat.Rat>):{ var _0 : go.GoFloat32; var _1 : Bool; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_rat.Rat> = _x;
        var _f = (0 : go.GoFloat32), _exact = false;
        var _b = ((@:checkr _x ?? throw "null pointer dereference")._b._abs : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L275"
        if ((_b.length) == ((0 : go.GoInt))) {
            _b = go._internal.math.big.Big__natone._natOne;
        };
        {
            var __tmp__ = go._internal.math.big.Big__quottofloat32._quotToFloat32((@:checkr _x ?? throw "null pointer dereference")._a._abs, _b);
            _f = @:tmpset0 __tmp__._0;
            _exact = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L279"
        if ((@:checkr _x ?? throw "null pointer dereference")._a._neg) {
            _f = -_f;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L282"
        return { _0 : _f, _1 : _exact };
    }
    @:keep
    @:tdfield
    static public function setFloat64( _z:go.Ref<go._internal.math.big.Big_rat.Rat>, _f:go.GoFloat64):go.Ref<go._internal.math.big.Big_rat.Rat> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_rat.Rat> = _z;
        {};
        var _bits = (go._internal.math.Math_float64bits.float64bits(_f) : go.GoUInt64);
        var _mantissa = (_bits & (4503599627370495i64 : go.GoUInt64) : go.GoUInt64);
        var _exp = ((((_bits >> (52i64 : go.GoUInt64) : go.GoUInt64)) & (2047i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L44"
        {
            final __value__ = _exp;
            if (__value__ == ((2047 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L46"
                return null;
            } else if (__value__ == ((0 : go.GoInt))) {
                _exp = (_exp - ((1022 : go.GoInt)) : go.GoInt);
            } else {
                _mantissa = (_mantissa | ((4503599627370496i64 : go.GoUInt64)) : go.GoUInt64);
                _exp = (_exp - ((1023 : go.GoInt)) : go.GoInt);
            };
        };
        var _shift = ((52 : go.GoInt) - _exp : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L57"
        while ((((_mantissa & (1i64 : go.GoUInt64) : go.GoUInt64) == (0i64 : go.GoUInt64)) && (_shift > (0 : go.GoInt) : Bool) : Bool)) {
            _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L59"
            _shift--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L62"
        (@:checkr _z ?? throw "null pointer dereference")._a.setUint64(_mantissa);
        (@:checkr _z ?? throw "null pointer dereference")._a._neg = (_f < (0 : go.GoFloat64) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L64"
        (@:checkr _z ?? throw "null pointer dereference")._b.set(go._internal.math.big.Big__intone._intOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L65"
        if ((_shift > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L66"
            (@:checkr _z ?? throw "null pointer dereference")._b.lsh((go.Go.setRef((@:checkr _z ?? throw "null pointer dereference")._b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (_shift : go.GoUInt));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L68"
            (@:checkr _z ?? throw "null pointer dereference")._a.lsh((go.Go.setRef((@:checkr _z ?? throw "null pointer dereference")._a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (-_shift : go.GoUInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L70"
        return _z._norm();
    }
}
