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
function _consumeToken(_v:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _token = ("" : go.GoString), _rest = ("" : go.GoString);
        var _notPos = (go._internal.strings.Strings_indexfunc.indexFunc(_v?.__copy__(), go._internal.mime.Mime__isnottokenchar._isNotTokenChar) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L268"
        if (_notPos == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L269"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : _v?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__() };
                _token = __tmp__._0;
                _rest = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L271"
        if (_notPos == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L272"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _v?.__copy__() };
                _token = __tmp__._0;
                _rest = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L274"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (_v.__slice__((0 : go.GoInt), _notPos) : go.GoString)?.__copy__(), _1 : (_v.__slice__(_notPos) : go.GoString)?.__copy__() };
            _token = __tmp__._0;
            _rest = __tmp__._1;
            __tmp__;
        };
    }
