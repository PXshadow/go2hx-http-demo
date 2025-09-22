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
@:keep @:allow(go._internal.net.http.Http.T_connLRU_asInterface) class T_connLRU_static_extension {
    @:keep
    @:tdfield
    static public function _len( _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU>):go.GoInt {
        @:recv var _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU> = _cl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2941"
        return ((@:checkr _cl ?? throw "null pointer dereference")._m.length);
    }
    @:keep
    @:tdfield
    static public function _remove( _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU>, _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU> = _cl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2933"
        {
            var __tmp__ = ((@:checkr _cl ?? throw "null pointer dereference")._m != null && (@:checkr _cl ?? throw "null pointer dereference")._m.__exists__(_pc) ? { _0 : (@:checkr _cl ?? throw "null pointer dereference")._m[_pc], _1 : true } : { _0 : (null : go.Ref<go._internal.container.list.List_element.Element>), _1 : false }), _ele:go.Ref<go._internal.container.list.List_element.Element> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2934"
                (@:checkr _cl ?? throw "null pointer dereference")._ll.remove(_ele);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2935"
                if ((@:checkr _cl ?? throw "null pointer dereference")._m != null) (@:checkr _cl ?? throw "null pointer dereference")._m.__remove__(_pc);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _removeOldest( _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU>):go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> {
        @:recv var _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU> = _cl;
        var _ele = (@:checkr _cl ?? throw "null pointer dereference")._ll.back();
        var _pc = (go.Go.typeAssert((@:checkr _ele ?? throw "null pointer dereference").value, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn })) : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2926"
        (@:checkr _cl ?? throw "null pointer dereference")._ll.remove(_ele);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2927"
        if ((@:checkr _cl ?? throw "null pointer dereference")._m != null) (@:checkr _cl ?? throw "null pointer dereference")._m.__remove__(_pc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2928"
        return _pc;
    }
    @:keep
    @:tdfield
    static public function _add( _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU>, _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _cl:go.Ref<go._internal.net.http.Http_t_connlru.T_connLRU> = _cl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2912"
        if (({
            final value = (@:checkr _cl ?? throw "null pointer dereference")._ll;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _cl ?? throw "null pointer dereference")._ll = go._internal.container.list.List_new_.new_();
            (@:checkr _cl ?? throw "null pointer dereference")._m = ({
                final x = new go.GoMap.GoRefMap<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, go.Ref<go._internal.container.list.List_element.Element>>();
                {};
                cast x;
            } : go.GoMap<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, go.Ref<go._internal.container.list.List_element.Element>>);
        };
        var _ele = (@:checkr _cl ?? throw "null pointer dereference")._ll.pushFront(new go.AnyInterface(go.Go.asInterface(_pc, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2917"
        {
            var __tmp__ = ((@:checkr _cl ?? throw "null pointer dereference")._m != null && (@:checkr _cl ?? throw "null pointer dereference")._m.__exists__(_pc) ? { _0 : (@:checkr _cl ?? throw "null pointer dereference")._m[_pc], _1 : true } : { _0 : (null : go.Ref<go._internal.container.list.List_element.Element>), _1 : false }), __12:go.Ref<go._internal.container.list.List_element.Element> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2918"
                throw new go.AnyInterface(("persistConn was already in LRU" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        (@:checkr _cl ?? throw "null pointer dereference")._m[_pc] = _ele;
    }
}
