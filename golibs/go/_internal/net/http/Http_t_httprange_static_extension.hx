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
@:keep @:allow(go._internal.net.http.Http.T_httpRange_asInterface) class T_httpRange_static_extension {
    @:keep
    @:tdfield
    static public function _mimeHeader( _r:go._internal.net.http.Http_t_httprange.T_httpRange, _contentType:go.GoString, _size:go.GoInt64):go._internal.net.textproto.Textproto_mimeheader.MIMEHeader {
        @:recv var _r:go._internal.net.http.Http_t_httprange.T_httpRange = _r?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L879"
        return (({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            x.set(("Content-Range" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[_r._contentRange(_size)?.__copy__()]).__setString__() : go.Slice<go.GoString>));
x.set(("Content-Type" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[_contentType?.__copy__()]).__setString__() : go.Slice<go.GoString>));
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader);
    }
    @:keep
    @:tdfield
    static public function _contentRange( _r:go._internal.net.http.Http_t_httprange.T_httpRange, _size:go.GoInt64):go.GoString {
        @:recv var _r:go._internal.net.http.Http_t_httprange.T_httpRange = _r?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L875"
        return go._internal.fmt.Fmt_sprintf.sprintf(("bytes %d-%d/%d" : go.GoString), new go.AnyInterface(_r._start, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))), new go.AnyInterface(((_r._start + _r._length : go.GoInt64) - (1i64 : go.GoInt64) : go.GoInt64), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))), new go.AnyInterface(_size, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))))?.__copy__();
    }
}
