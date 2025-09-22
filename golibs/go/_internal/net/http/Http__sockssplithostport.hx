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
function _sockssplitHostPort(_address:go.GoString):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } {
        var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_address?.__copy__()), _host:go.GoString = __tmp__._0, _port:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L163"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L164"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : _err };
        };
        var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_port?.__copy__()), _portnum:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L167"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L168"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L170"
        if ((((1 : go.GoInt) > _portnum : Bool) || (_portnum > (65535 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L171"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : go._internal.errors.Errors_new_.new_((("port number out of range " : go.GoString) + _port?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L173"
        return { _0 : _host?.__copy__(), _1 : _portnum, _2 : (null : go.Error) };
    }
