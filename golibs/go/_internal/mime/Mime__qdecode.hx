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
function _qDecode(_s:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _dec = (new go.Slice<go.GoUInt8>((_s.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L365"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L366"
                {
                    var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
                    if (_c == ((95 : go.GoUInt8))) {
                        _dec[(_n : go.GoInt)] = (32 : go.GoUInt8);
                    } else if (_c == ((61 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L370"
                        if (((_i + (2 : go.GoInt) : go.GoInt) >= (_s.length) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L371"
                            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.mime.Mime__errinvalidword._errInvalidWord };
                        };
                        var __tmp__ = go._internal.mime.Mime__readhexbyte._readHexByte(_s[(_i + (1 : go.GoInt) : go.GoInt)], _s[(_i + (2 : go.GoInt) : go.GoInt)]), _b:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L374"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L375"
                            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                        };
                        _dec[(_n : go.GoInt)] = _b;
                        _i = (_i + ((2 : go.GoInt)) : go.GoInt);
                    } else if (((((((_c <= (126 : go.GoUInt8) : Bool) && (_c >= (32 : go.GoUInt8) : Bool) : Bool)) || _c == ((10 : go.GoUInt8)) : Bool) || _c == ((13 : go.GoUInt8)) : Bool) || (_c == (9 : go.GoUInt8)) : Bool)) {
                        _dec[(_n : go.GoInt)] = _c;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L382"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.mime.Mime__errinvalidword._errInvalidWord };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L384"
                _n++;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L387"
        return { _0 : (_dec.__slice__(0, _n) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
