package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function readUvarint(_r:go._internal.io.Io_bytereader.ByteReader):{ var _0 : go.GoUInt64; var _1 : go.Error; } {
        var _x:go.GoUInt64 = (0 : go.GoUInt64);
        var _s:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L135"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (10 : go.GoInt) : Bool)) {
                var __tmp__ = _r.readByte(), _b:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L137"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L138"
                    if (((_i > (0 : go.GoInt) : Bool) && (({
                        final __t__ = _err;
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
                    })) : Bool)) {
                        _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L141"
                    return { _0 : _x, _1 : _err };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L143"
                if ((_b < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L144"
                    if (((_i == (9 : go.GoInt)) && (_b > (1 : go.GoUInt8) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L145"
                        return { _0 : _x, _1 : go._internal.encoding.binary.Binary__erroverflow._errOverflow };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L147"
                    return { _0 : (_x | ((_b : go.GoUInt64) << _s : go.GoUInt64) : go.GoUInt64), _1 : (null : go.Error) };
                };
_x = (_x | ((((_b & (127 : go.GoUInt8) : go.GoUInt8) : go.GoUInt64) << _s : go.GoUInt64)) : go.GoUInt64);
_s = (_s + ((7u32 : go.GoUInt)) : go.GoUInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L152"
        return { _0 : _x, _1 : go._internal.encoding.binary.Binary__erroverflow._errOverflow };
    }
