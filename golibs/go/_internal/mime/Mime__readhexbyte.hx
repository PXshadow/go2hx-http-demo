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
function _readHexByte(_a:go.GoUInt8, _b:go.GoUInt8):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        var _hb:go.GoUInt8 = (0 : go.GoUInt8), _lb:go.GoUInt8 = (0 : go.GoUInt8);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L394"
        {
            {
                var __tmp__ = go._internal.mime.Mime__fromhex._fromHex(_a);
                _hb = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L395"
                return { _0 : (0 : go.GoUInt8), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L397"
        {
            {
                var __tmp__ = go._internal.mime.Mime__fromhex._fromHex(_b);
                _lb = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L398"
                return { _0 : (0 : go.GoUInt8), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L400"
        return { _0 : ((_hb << (4i64 : go.GoUInt64) : go.GoUInt8) | _lb : go.GoUInt8), _1 : (null : go.Error) };
    }
