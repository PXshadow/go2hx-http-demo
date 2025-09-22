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
function _percentHexUnescape(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _percents = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L352"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L353"
                if (_s[(_i : go.GoInt)] != ((37 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L354"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L355"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L357"
                _percents++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L358"
                if (((((_i + (2 : go.GoInt) : go.GoInt) >= (_s.length) : Bool) || !go._internal.mime.Mime__ishex._ishex(_s[(_i + (1 : go.GoInt) : go.GoInt)]) : Bool) || !go._internal.mime.Mime__ishex._ishex(_s[(_i + (2 : go.GoInt) : go.GoInt)]) : Bool)) {
                    _s = (_s.__slice__(_i) : go.GoString)?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L360"
                    if (((_s.length) > (3 : go.GoInt) : Bool)) {
                        _s = (_s.__slice__((0 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L363"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("mime: bogus characters after %%: %q" : go.GoString), new go.AnyInterface(_s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                };
                _i = (_i + ((3 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L367"
        if (_percents == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L368"
            return { _0 : _s?.__copy__(), _1 : (null : go.Error) };
        };
        var _t = (new go.Slice<go.GoUInt8>(((_s.length) - ((2 : go.GoInt) * _percents : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _j = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L373"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L374"
                {
                    final __value__ = _s[(_i : go.GoInt)];
                    if (__value__ == ((37 : go.GoUInt8))) {
                        _t[(_j : go.GoInt)] = ((go._internal.mime.Mime__unhex._unhex(_s[(_i + (1 : go.GoInt) : go.GoInt)]) << (4i64 : go.GoUInt64) : go.GoUInt8) | go._internal.mime.Mime__unhex._unhex(_s[(_i + (2 : go.GoInt) : go.GoInt)]) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L377"
                        _j++;
                        _i = (_i + ((3 : go.GoInt)) : go.GoInt);
                    } else {
                        _t[(_j : go.GoInt)] = _s[(_i : go.GoInt)];
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L381"
                        _j++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L382"
                        _i++;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L385"
        return { _0 : (_t : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
