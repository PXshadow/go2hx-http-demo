package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
function detectContentType(_data:go.Slice<go.GoUInt8>):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L22"
        if (((_data.length) > (512 : go.GoInt) : Bool)) {
            _data = (_data.__slice__(0, (512 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        var _firstNonWS = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L28"
        while (((_firstNonWS < (_data.length) : Bool) && go._internal.net.http.Http__isws._isWS(_data[(_firstNonWS : go.GoInt)]) : Bool)) {
            {};
            _firstNonWS++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L31"
        if (go._internal.net.http.Http__sniffsignatures._sniffSignatures != null) for (__12 => _sig in go._internal.net.http.Http__sniffsignatures._sniffSignatures) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L32"
            {
                var _ct = (_sig._match(_data, _firstNonWS)?.__copy__() : go.GoString);
                if (_ct != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L33"
                    return _ct?.__copy__();
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L37"
        return ("application/octet-stream" : go.GoString);
    }
