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
function _fixPragmaCacheControl(_header:go._internal.net.http.Http_header.Header):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L215"
        {
            var __tmp__ = (_header != null && _header.__exists__(("Pragma" : go.GoString)) ? { _0 : _header[("Pragma" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), _hp:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (((_ok && ((_hp.length) > (0 : go.GoInt) : Bool) : Bool) && (_hp[(0 : go.GoInt)] == ("no-cache" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L216"
                {
                    var __tmp__ = (_header != null && _header.__exists__(("Cache-Control" : go.GoString)) ? { _0 : _header[("Cache-Control" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _presentcc:Bool = __tmp__._1;
                    if (!_presentcc) {
                        _header[("Cache-Control" : go.GoString)] = (new go.Slice<go.GoString>(1, 1, ...[("no-cache" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
                    };
                };
            };
        };
    }
