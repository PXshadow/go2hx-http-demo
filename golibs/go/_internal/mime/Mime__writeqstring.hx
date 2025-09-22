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
function _writeQString(_buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _s:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L145"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L146"
                {
                    var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
                    if (_b == ((32 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L148"
                        _buf.writeByte((95 : go.GoUInt8));
                    } else if ((((((_b >= (33 : go.GoUInt8) : Bool) && (_b <= (126 : go.GoUInt8) : Bool) : Bool) && _b != ((61 : go.GoUInt8)) : Bool) && _b != ((63 : go.GoUInt8)) : Bool) && (_b != (95 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L150"
                        _buf.writeByte(_b);
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L152"
                        _buf.writeByte((61 : go.GoUInt8));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L153"
                        _buf.writeByte(("0123456789ABCDEF" : go.GoString)[((_b >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)]);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L154"
                        _buf.writeByte(("0123456789ABCDEF" : go.GoString)[((_b & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]);
                    };
                };
                _i++;
            };
        };
    }
