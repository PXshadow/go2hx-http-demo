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
@:keep @:allow(go._internal.net.http.Http.T_onceCloseListener_asInterface) class T_onceCloseListener_static_extension {
    @:keep
    @:tdfield
    static public function _close( _oc:go.Ref<go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener>):Void {
        @:recv var _oc:go.Ref<go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener> = _oc;
        (@:checkr _oc ?? throw "null pointer dereference")._closeErr = (@:checkr _oc ?? throw "null pointer dereference").listener.close();
    }
    @:keep
    @:tdfield
    static public function close( _oc:go.Ref<go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener>):go.Error {
        @:recv var _oc:go.Ref<go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener> = _oc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3498"
        (@:checkr _oc ?? throw "null pointer dereference")._once.do_(_oc._close);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3499"
        return (@:checkr _oc ?? throw "null pointer dereference")._closeErr;
    }
    @:embedded
    @:embeddededffieldsffun
    public static function addr( __self__:go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener):go._internal.net.Net_addr.Addr return @:_5 __self__.addr();
    @:embedded
    @:embeddededffieldsffun
    public static function accept( __self__:go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_5 __self__.accept();
}
