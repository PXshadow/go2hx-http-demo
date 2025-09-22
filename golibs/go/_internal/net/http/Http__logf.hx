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
function _logf(_r:go.Ref<go._internal.net.http.Http_request.Request>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_r.context().value(new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_servercontextkey.serverContextKey, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey })))), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer })) : go.Ref<go._internal.net.http.Http_server.Server>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.http.Http_server.Server>), _1 : false };
        }, _s = __tmp__._0, __12 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3223"
        if ((({
            final value = _s;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr _s ?? throw "null pointer dereference").errorLog;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3224"
            (@:checkr _s ?? throw "null pointer dereference").errorLog.printf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3226"
            go._internal.log.Log_printf.printf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        };
    }
