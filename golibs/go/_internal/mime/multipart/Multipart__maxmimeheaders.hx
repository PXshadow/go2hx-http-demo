package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
function _maxMIMEHeaders():go.GoInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L356"
        {
            var _s = (go._internal.mime.multipart.Multipart__multipartmaxheaders._multipartMaxHeaders.value()?.__copy__() : go.GoString);
            if (_s != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L357"
                {
                    var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_s?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _v:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (((_err == null) && (_v >= (0i64 : go.GoInt64) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L358"
                        go._internal.mime.multipart.Multipart__multipartmaxheaders._multipartMaxHeaders.incNonDefault();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L359"
                        return _v;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L362"
        return (10000i64 : go.GoInt64);
    }
