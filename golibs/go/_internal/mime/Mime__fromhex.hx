package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function _fromHex(_b:go.GoUInt8):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L404"
        if (((_b >= (48 : go.GoUInt8) : Bool) && (_b <= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L406"
            return { _0 : (_b - (48 : go.GoUInt8) : go.GoUInt8), _1 : (null : go.Error) };
        } else if (((_b >= (65 : go.GoUInt8) : Bool) && (_b <= (70 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L408"
            return { _0 : ((_b - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8), _1 : (null : go.Error) };
        } else if (((_b >= (97 : go.GoUInt8) : Bool) && (_b <= (102 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L411"
            return { _0 : ((_b - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L413"
        return { _0 : (0 : go.GoUInt8), _1 : go._internal.fmt.Fmt_errorf.errorf(("mime: invalid hex byte %#02x" : go.GoString), new go.AnyInterface(_b, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind)))) };
    }
