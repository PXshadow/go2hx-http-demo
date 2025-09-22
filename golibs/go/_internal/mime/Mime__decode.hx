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
function _decode(_encoding:go.GoUInt8, _text:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L305"
        {
            final __value__ = _encoding;
            if (__value__ == ((66 : go.GoUInt8)) || __value__ == ((98 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L307"
                return go._internal.encoding.base64.Base64_stdencoding.stdEncoding.decodeString(_text?.__copy__());
            } else if (__value__ == ((81 : go.GoUInt8)) || __value__ == ((113 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L309"
                return go._internal.mime.Mime__qdecode._qDecode(_text?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L311"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.mime.Mime__errinvalidword._errInvalidWord };
            };
        };
    }
