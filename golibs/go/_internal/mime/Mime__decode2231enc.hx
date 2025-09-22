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
function _decode2231Enc(_v:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } {
        var _sv = go._internal.strings.Strings_splitn.splitN(_v?.__copy__(), ("\'" : go.GoString), (3 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L237"
        if ((_sv.length) != ((3 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L238"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
        };
        var _charset = (go._internal.strings.Strings_tolower.toLower(_sv[(0 : go.GoInt)]?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L244"
        if ((_charset.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L245"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L247"
        if (((_charset != ("us-ascii" : go.GoString)) && (_charset != ("utf-8" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L249"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
        };
        var __tmp__ = go._internal.mime.Mime__percenthexunescape._percentHexUnescape(_sv[(2 : go.GoInt)]?.__copy__()), _encv:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L252"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L253"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L255"
        return { _0 : _encv?.__copy__(), _1 : true };
    }
