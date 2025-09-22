package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.encoding.hex.Hex.T_decoder_asInterface) class T_decoder_static_extension {
    @:keep
    @:tdfield
    static public function read( _d:go.Ref<go._internal.encoding.hex.Hex_t_decoder.T_decoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.encoding.hex.Hex_t_decoder.T_decoder> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L190"
        if (((((@:checkr _d ?? throw "null pointer dereference")._in.length) < (2 : go.GoInt) : Bool) && ((@:checkr _d ?? throw "null pointer dereference")._err == null) : Bool)) {
            var _numCopy:go.GoInt = (0 : go.GoInt), _numRead:go.GoInt = (0 : go.GoInt);
            _numCopy = ((@:checkr _d ?? throw "null pointer dereference")._arr.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__((@:checkr _d ?? throw "null pointer dereference")._in);
            {
                var __tmp__ = (@:checkr _d ?? throw "null pointer dereference")._r.read(((@:checkr _d ?? throw "null pointer dereference")._arr.__slice__(_numCopy) : go.Slice<go.GoUInt8>));
                _numRead = @:tmpset0 __tmp__._0;
                (@:checkr _d ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            (@:checkr _d ?? throw "null pointer dereference")._in = ((@:checkr _d ?? throw "null pointer dereference")._arr.__slice__(0, (_numCopy + _numRead : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L195"
            if (((({
                final __t__ = (@:checkr _d ?? throw "null pointer dereference")._err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) && ((((@:checkr _d ?? throw "null pointer dereference")._in.length) % (2 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L197"
                {
                    var _a = ((go.Go.str(255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
0,
1,
2,
3,
4,
5,
6,
"\x07\x08\t",
255,
255,
255,
255,
255,
255,
255,
"\n\x0B\x0C\r",
14,
15,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
"\n\x0B\x0C\r",
14,
15,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255,
255) : go.GoString)[((@:checkr _d ?? throw "null pointer dereference")._in[(((@:checkr _d ?? throw "null pointer dereference")._in.length) - (1 : go.GoInt) : go.GoInt)] : go.GoInt)] : go.GoUInt8);
                    if ((_a > (15 : go.GoUInt8) : Bool)) {
                        (@:checkr _d ?? throw "null pointer dereference")._err = go.Go.asInterface(((@:checkr _d ?? throw "null pointer dereference")._in[(((@:checkr _d ?? throw "null pointer dereference")._in.length) - (1 : go.GoInt) : go.GoInt)] : go._internal.encoding.hex.Hex_invalidbyteerror.InvalidByteError), _internal.gotype.Gotype___type__godot_internaldotencodingdothexdothex_invalidbyteerrordotinvalidbyteerror.__type__godot_internaldotencodingdothexdotHex_invalidbyteerrordotInvalidByteError);
                    } else {
                        (@:checkr _d ?? throw "null pointer dereference")._err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L206"
        {
            var _numAvail = (((@:checkr _d ?? throw "null pointer dereference")._in.length) / (2 : go.GoInt) : go.GoInt);
            if (((_p.length) > _numAvail : Bool)) {
                _p = (_p.__slice__(0, _numAvail) : go.Slice<go.GoUInt8>);
            };
        };
        var __tmp__ = go._internal.encoding.hex.Hex_decode.decode(_p, ((@:checkr _d ?? throw "null pointer dereference")._in.__slice__(0, ((_p.length) * (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)), _numDec:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        (@:checkr _d ?? throw "null pointer dereference")._in = ((@:checkr _d ?? throw "null pointer dereference")._in.__slice__(((2 : go.GoInt) * _numDec : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L211"
        if (_err != null) {
            {
                final __tmp__0 = (null : go.Slice<go.GoUInt8>);
                final __tmp__1 = _err;
                (@:checkr _d ?? throw "null pointer dereference")._in = @:binopAssign __tmp__0;
                (@:checkr _d ?? throw "null pointer dereference")._err = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L215"
        if ((((@:checkr _d ?? throw "null pointer dereference")._in.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L216"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _numDec, _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L218"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _numDec, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
