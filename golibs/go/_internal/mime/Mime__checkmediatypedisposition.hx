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
function _checkMediaTypeDisposition(_s:go.GoString):go.Error {
        var __tmp__ = go._internal.mime.Mime__consumetoken._consumeToken(_s?.__copy__()), _typ:go.GoString = __tmp__._0, _rest:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L105"
        if (_typ == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L106"
            return go._internal.errors.Errors_new_.new_(("mime: no media type" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L108"
        if (_rest == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L109"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L111"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), ("/" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L112"
            return go._internal.errors.Errors_new_.new_(("mime: expected slash after first token" : go.GoString));
        };
        var __tmp__ = go._internal.mime.Mime__consumetoken._consumeToken((_rest.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__()), _subtype:go.GoString = __tmp__._0, _rest:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L115"
        if (_subtype == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L116"
            return go._internal.errors.Errors_new_.new_(("mime: expected token after slash" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L118"
        if (_rest != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L119"
            return go._internal.errors.Errors_new_.new_(("mime: unexpected content after media subtype" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L121"
        return (null : go.Error);
    }
