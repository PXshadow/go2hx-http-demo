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
@:keep @:allow(go._internal.net.http.Http.T_transferReader_asInterface) class T_transferReader_static_extension {
    @:keep
    @:tdfield
    static public function _parseTransferEncoding( _t:go.Ref<go._internal.net.http.Http_t_transferreader.T_transferReader>):go.Error {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferreader.T_transferReader> = _t;
        var __tmp__ = ((@:checkr _t ?? throw "null pointer dereference").header != null && (@:checkr _t ?? throw "null pointer dereference").header.__exists__(("Transfer-Encoding" : go.GoString)) ? { _0 : (@:checkr _t ?? throw "null pointer dereference").header[("Transfer-Encoding" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), _raw:go.Slice<go.GoString> = __tmp__._0, _present:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L628"
        if (!_present) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L629"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L631"
        if ((@:checkr _t ?? throw "null pointer dereference").header != null) (@:checkr _t ?? throw "null pointer dereference").header.__remove__(("Transfer-Encoding" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L634"
        if (!_t._protoAtLeast((1 : go.GoInt), (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L635"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L642"
        if ((_raw.length) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L643"
            return go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_unsupportedteerror.T_unsupportedTEError(go._internal.fmt.Fmt_sprintf.sprintf(("too many transfer encodings: %q" : go.GoString), new go.AnyInterface(_raw, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))))?.__copy__()) : go._internal.net.http.Http_t_unsupportedteerror.T_unsupportedTEError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_unsupportedteerrordott_unsupportedteerror.__type__godot_internaldotnetdothttpdotHttp_t_unsupportedteerrordotT_unsupportedTEError })) : go.Ref<go._internal.net.http.Http_t_unsupportedteerror.T_unsupportedTEError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_unsupportedteerrordott_unsupportedteerror.__type__godot_internaldotnetdothttpdotHttp_t_unsupportedteerrordotT_unsupportedTEError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L645"
        if (!go._internal.net.http.internal.ascii.Ascii_equalfold.equalFold(_raw[(0 : go.GoInt)]?.__copy__(), ("chunked" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L646"
            return go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_unsupportedteerror.T_unsupportedTEError(go._internal.fmt.Fmt_sprintf.sprintf(("unsupported transfer encoding: %q" : go.GoString), new go.AnyInterface(_raw[(0 : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__()) : go._internal.net.http.Http_t_unsupportedteerror.T_unsupportedTEError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_unsupportedteerrordott_unsupportedteerror.__type__godot_internaldotnetdothttpdotHttp_t_unsupportedteerrordotT_unsupportedTEError })) : go.Ref<go._internal.net.http.Http_t_unsupportedteerror.T_unsupportedTEError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_unsupportedteerrordott_unsupportedteerror.__type__godot_internaldotnetdothttpdotHttp_t_unsupportedteerrordotT_unsupportedTEError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L660"
        if ((@:checkr _t ?? throw "null pointer dereference").header != null) (@:checkr _t ?? throw "null pointer dereference").header.__remove__(("Content-Length" : go.GoString));
        (@:checkr _t ?? throw "null pointer dereference").chunked = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L663"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _protoAtLeast( _t:go.Ref<go._internal.net.http.Http_t_transferreader.T_transferReader>, _m:go.GoInt, _n:go.GoInt):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferreader.T_transferReader> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L451"
        return (((@:checkr _t ?? throw "null pointer dereference").protoMajor > _m : Bool) || ((((@:checkr _t ?? throw "null pointer dereference").protoMajor == _m) && ((@:checkr _t ?? throw "null pointer dereference").protoMinor >= _n : Bool) : Bool)) : Bool);
    }
}
