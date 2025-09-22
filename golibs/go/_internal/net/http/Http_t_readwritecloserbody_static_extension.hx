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
@:keep @:allow(go._internal.net.http.Http.T_readWriteCloserBody_asInterface) class T_readWriteCloserBody_static_extension {
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.net.http.Http_t_readwritecloserbody.T_readWriteCloserBody>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_readwritecloserbody.T_readWriteCloserBody> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2396"
        if (({
            final value = (@:checkr _b ?? throw "null pointer dereference")._br;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2397"
            {
                var _n = ((@:checkr _b ?? throw "null pointer dereference")._br.buffered() : go.GoInt);
                if (((_p.length) > _n : Bool)) {
                    _p = (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>);
                };
            };
            {
                var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._br.read(_p);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2401"
            if ((@:checkr _b ?? throw "null pointer dereference")._br.buffered() == ((0 : go.GoInt))) {
                (@:checkr _b ?? throw "null pointer dereference")._br = null;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2404"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2406"
        return (@:checkr _b ?? throw "null pointer dereference").readWriteCloser.read(_p);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.http.Http_t_readwritecloserbody.T_readWriteCloserBody, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.http.Http_t_readwritecloserbody.T_readWriteCloserBody):go.Error return @:_5 __self__.close();
}
