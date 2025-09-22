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
@:keep @:allow(go._internal.net.http.Http.T_htmlSig_asInterface) class T_htmlSig_static_extension {
    @:keep
    @:tdfield
    static public function _match( _h:go._internal.net.http.Http_t_htmlsig.T_htmlSig, _data:go.Slice<go.GoUInt8>, _firstNonWS:go.GoInt):go.GoString {
        @:recv var _h:go._internal.net.http.Http_t_htmlsig.T_htmlSig = _h;
        _data = (_data.__slice__(_firstNonWS) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L241"
        if (((_data.length) < ((_h.length) + (1 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L242"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L244"
        if (_h != null) for (_i => _b in _h) {
            var _db = (_data[(_i : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L246"
            if ((((65 : go.GoUInt8) <= _b : Bool) && (_b <= (90 : go.GoUInt8) : Bool) : Bool)) {
                _db = (_db & ((223 : go.GoUInt8)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L249"
            if (_b != (_db)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L250"
                return (go.Go.str() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L254"
        if (!go._internal.net.http.Http__istt._isTT(_data[(_h.length : go.GoInt)])) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L255"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L257"
        return ("text/html; charset=utf-8" : go.GoString);
    }
}
