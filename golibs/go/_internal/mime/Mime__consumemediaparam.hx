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
function _consumeMediaParam(_v:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; } {
        var _param = ("" : go.GoString), _value = ("" : go.GoString), _rest = ("" : go.GoString);
        _rest = go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_v?.__copy__(), go._internal.unicode.Unicode_isspace.isSpace)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L323"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), (";" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L324"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _v?.__copy__() };
                _param = __tmp__._0;
                _value = __tmp__._1;
                _rest = __tmp__._2;
                __tmp__;
            };
        };
        _rest = (_rest.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        _rest = go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_rest?.__copy__(), go._internal.unicode.Unicode_isspace.isSpace)?.__copy__();
        {
            var __tmp__ = go._internal.mime.Mime__consumetoken._consumeToken(_rest?.__copy__());
            _param = @:tmpset0 __tmp__._0?.__copy__();
            _rest = @:tmpset0 __tmp__._1?.__copy__();
        };
        _param = go._internal.strings.Strings_tolower.toLower(_param?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L331"
        if (_param == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L332"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _v?.__copy__() };
                _param = __tmp__._0;
                _value = __tmp__._1;
                _rest = __tmp__._2;
                __tmp__;
            };
        };
        _rest = go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_rest?.__copy__(), go._internal.unicode.Unicode_isspace.isSpace)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L336"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), ("=" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L337"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _v?.__copy__() };
                _param = __tmp__._0;
                _value = __tmp__._1;
                _rest = __tmp__._2;
                __tmp__;
            };
        };
        _rest = (_rest.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        _rest = go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_rest?.__copy__(), go._internal.unicode.Unicode_isspace.isSpace)?.__copy__();
        var __tmp__ = go._internal.mime.Mime__consumevalue._consumeValue(_rest?.__copy__()), _value:go.GoString = __tmp__._0, _rest2:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L342"
        if (((_value == (go.Go.str() : go.GoString)) && (_rest2 == _rest) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L343"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _v?.__copy__() };
                _param = __tmp__._0;
                _value = __tmp__._1;
                _rest = __tmp__._2;
                __tmp__;
            };
        };
        _rest = _rest2?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L346"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; } = { _0 : _param?.__copy__(), _1 : _value?.__copy__(), _2 : _rest?.__copy__() };
            _param = __tmp__._0;
            _value = __tmp__._1;
            _rest = __tmp__._2;
            __tmp__;
        };
    }
