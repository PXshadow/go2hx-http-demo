package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
function _fromHex(_b:go.GoUInt8):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L31"
        if (((_b >= (48 : go.GoUInt8) : Bool) && (_b <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L33"
            return { _0 : (_b - (48 : go.GoUInt8) : go.GoUInt8), _1 : (null : go.Error) };
        } else if (((_b >= (65 : go.GoUInt8) : Bool) && (_b <= (70 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L35"
            return { _0 : ((_b - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8), _1 : (null : go.Error) };
        } else if (((_b >= (97 : go.GoUInt8) : Bool) && (_b <= (102 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L38"
            return { _0 : ((_b - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L40"
        return { _0 : (0 : go.GoUInt8), _1 : go._internal.fmt.Fmt_errorf.errorf(("quotedprintable: invalid hex byte 0x%02x" : go.GoString), new go.AnyInterface(_b, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind)))) };
    }
