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
@:keep @:allow(go._internal.net.http.Http.T_socksDialer_asInterface) class T_socksDialer_static_extension {
    @:keep
    @:tdfield
    static public function _pathAddrs( _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer>, _address:go.GoString):{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go._internal.net.Net_addr.Addr; var _2 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer> = _d;
        var _proxy = (null : go._internal.net.Net_addr.Addr), _dst = (null : go._internal.net.Net_addr.Addr), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L404"
        if ((new go.Slice<go.GoString>(2, 2, ...[(@:checkr _d ?? throw "null pointer dereference")._proxyAddress?.__copy__(), _address?.__copy__()]).__setString__() : go.Slice<go.GoString>) != null) for (_i => _s in (new go.Slice<go.GoString>(2, 2, ...[(@:checkr _d ?? throw "null pointer dereference")._proxyAddress?.__copy__(), _address?.__copy__()]).__setString__() : go.Slice<go.GoString>)) {
            var __tmp__ = go._internal.net.http.Http__sockssplithostport._sockssplitHostPort(_s?.__copy__()), _host:go.GoString = __tmp__._0, _port:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L406"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L407"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go._internal.net.Net_addr.Addr; var _2 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : (null : go._internal.net.Net_addr.Addr), _2 : _err };
                    _proxy = __tmp__._0;
                    _dst = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            var _a = (go.Go.setRef(({ port : _port } : go._internal.net.http.Http_t_socksaddr.T_socksAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksaddrdott_socksaddr.__type__godot_internaldotnetdothttpdotHttp_t_socksaddrdotT_socksAddr })) : go.Ref<go._internal.net.http.Http_t_socksaddr.T_socksAddr>);
            (@:checkr _a ?? throw "null pointer dereference").iP = go._internal.net.Net_parseip.parseIP(_host?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L411"
            if ((@:checkr _a ?? throw "null pointer dereference").iP == null) {
                (@:checkr _a ?? throw "null pointer dereference").name = _host?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L414"
            if (_i == ((0 : go.GoInt))) {
                _proxy = go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksaddrdott_socksaddr.__type__godot_internaldotnetdothttpdotHttp_t_socksaddrdotT_socksAddr }));
            } else {
                _dst = go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksaddrdott_socksaddr.__type__godot_internaldotnetdothttpdotHttp_t_socksaddrdotT_socksAddr }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L420"
        return { _0 : _proxy, _1 : _dst, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function _validateTarget( _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer>, _network:go.GoString, _address:go.GoString):go.Error {
        @:recv var _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L390"
        {
            final __value__ = _network;
            if (__value__ == (("tcp" : go.GoString)) || __value__ == (("tcp6" : go.GoString)) || __value__ == (("tcp4" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L393"
                return go._internal.errors.Errors_new_.new_(("network not implemented" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L395"
        {
            final __value__ = (@:checkr _d ?? throw "null pointer dereference")._cmd;
            if (__value__ == ((1 : go._internal.net.http.Http_t_sockscommand.T_socksCommand)) || __value__ == ((2 : go._internal.net.http.Http_t_sockscommand.T_socksCommand))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L398"
                return go._internal.errors.Errors_new_.new_(("command not implemented" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L400"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function dial( _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer>, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L367"
        {
            var _err = (_d._validateTarget(_network?.__copy__(), _address?.__copy__()) : go.Error);
            if (_err != null) {
                var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L369"
                return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        var _err:go.Error = (null : go.Error);
        var _c:go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L373"
        if ((@:checkr _d ?? throw "null pointer dereference").proxyDial != null) {
            {
                var __tmp__ = (@:checkr _d ?? throw "null pointer dereference").proxyDial(go._internal.context.Context_background.background(), (@:checkr _d ?? throw "null pointer dereference")._proxyNetwork?.__copy__(), (@:checkr _d ?? throw "null pointer dereference")._proxyAddress?.__copy__());
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        } else {
            {
                var __tmp__ = go._internal.net.Net_dial.dial((@:checkr _d ?? throw "null pointer dereference")._proxyNetwork?.__copy__(), (@:checkr _d ?? throw "null pointer dereference")._proxyAddress?.__copy__());
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L378"
        if (_err != null) {
            var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L380"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L382"
        {
            var __tmp__ = _d.dialWithConn(go._internal.context.Context_background.background(), _c, _network?.__copy__(), _address?.__copy__()), __12:go._internal.net.Net_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L383"
                _c.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L384"
                return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L386"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function dialWithConn( _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer>, _ctx:go._internal.context.Context_context.Context, _c:go._internal.net.Net_conn.Conn, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L344"
        {
            var _err = (_d._validateTarget(_network?.__copy__(), _address?.__copy__()) : go.Error);
            if (_err != null) {
                var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L346"
                return { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L348"
        if (_ctx == null) {
            var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L350"
            return { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : go._internal.errors.Errors_new_.new_(("nil context" : go.GoString)) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = _d._connect(_ctx, _c, _address?.__copy__()), _a:go._internal.net.Net_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L353"
        if (_err != null) {
            var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L355"
            return { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L357"
        return { _0 : _a, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function dialContext( _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L308"
        {
            var _err = (_d._validateTarget(_network?.__copy__(), _address?.__copy__()) : go.Error);
            if (_err != null) {
                var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L310"
                return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L312"
        if (_ctx == null) {
            var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L314"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : go._internal.errors.Errors_new_.new_(("nil context" : go.GoString)) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var _err:go.Error = (null : go.Error);
        var _c:go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L318"
        if ((@:checkr _d ?? throw "null pointer dereference").proxyDial != null) {
            {
                var __tmp__ = (@:checkr _d ?? throw "null pointer dereference").proxyDial(_ctx, (@:checkr _d ?? throw "null pointer dereference")._proxyNetwork?.__copy__(), (@:checkr _d ?? throw "null pointer dereference")._proxyAddress?.__copy__());
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        } else {
            var _dd:go._internal.net.Net_dialer.Dialer = ({} : go._internal.net.Net_dialer.Dialer);
            {
                var __tmp__ = _dd.dialContext(_ctx, (@:checkr _d ?? throw "null pointer dereference")._proxyNetwork?.__copy__(), (@:checkr _d ?? throw "null pointer dereference")._proxyAddress?.__copy__());
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L324"
        if (_err != null) {
            var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L326"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = _d._connect(_ctx, _c, _address?.__copy__()), _a:go._internal.net.Net_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L329"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L330"
            _c.close();
            var __tmp__ = _d._pathAddrs(_address?.__copy__()), _proxy:go._internal.net.Net_addr.Addr = __tmp__._0, _dst:go._internal.net.Net_addr.Addr = __tmp__._1, __12:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L332"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ((@:checkr _d ?? throw "null pointer dereference")._cmd.string() : go.GoString)?.__copy__(), net : _network?.__copy__(), source : _proxy, addr : _dst, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L334"
        return { _0 : go.Go.asInterface((go.Go.setRef(({ conn : _c, _boundAddr : _a } : go._internal.net.http.Http_t_socksconn.T_socksConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksconndott_socksconn.__type__godot_internaldotnetdothttpdotHttp_t_socksconndotT_socksConn })) : go.Ref<go._internal.net.http.Http_t_socksconn.T_socksConn>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksconndott_socksconn.__type__godot_internaldotnetdothttpdotHttp_t_socksconndotT_socksConn })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _connect( _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer>, _ctx:go._internal.context.Context_context.Context, _c:go._internal.net.Net_conn.Conn, _address:go.GoString):{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.http.Http_t_socksdialer.T_socksDialer> = _d;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _0 = (null : go._internal.net.Net_addr.Addr), _ctxErr = (null : go.Error);
        try {
            var __tmp__ = go._internal.net.http.Http__sockssplithostport._sockssplitHostPort(_address?.__copy__()), _host:go.GoString = __tmp__._0, _port:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L29"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L30"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : _err };
                    _0 = __tmp__._0;
                    _ctxErr = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L32"
            {
                var __tmp__ = _ctx.deadline(), _deadline:go._internal.time.Time_time.Time = __tmp__._0, _ok:Bool = __tmp__._1;
                if ((_ok && !_deadline.isZero() : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L33"
                    _c.setDeadline(_deadline?.__copy__());
                    {
                        var _a0 = go._internal.net.http.Http__socksnodeadline._socksnoDeadline;
                        final __f__ = _c.setDeadline;
                        __deferstack__.unshift({ ran : false, f : () -> __f__(_a0?.__copy__()) });
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L36"
            if (({
                final __t__ = _ctx;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != (({
                final __t__ = go._internal.context.Context_background.background();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                var _errCh = (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>);
                var _done = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                {
                    __deferstack__.unshift({ ran : false, f : () -> ({
                        var a = function():Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L40"
                            if (_done != null) _done.__close__();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L41"
                            if (_ctxErr == null) {
                                _ctxErr = _errCh.__get__();
                            };
                        };
                        a();
                    }) });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L45"
                go.Go.routine(() -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L46"
                        {
                            var __select__ = true;
                            var __c__0 = null;
var __c__1 = null;
                            while (__select__) {
                                if ({
                                    if (__c__0 == null) {
                                        __c__0 = _ctx.done();
                                    };
                                    __c__0 != null && __c__0.__isGet__(true);
                                }) {
                                    __select__ = false;
                                    {
                                        __c__0.__get__();
                                        {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L48"
                                            _c.setDeadline(go._internal.net.http.Http__socksalongtimeago._socksaLongTimeAgo?.__copy__());
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L49"
                                            _errCh.__send__(_ctx.err());
                                        };
                                    };
                                } else if ({
                                    if (__c__1 == null) {
                                        __c__1 = _done;
                                    };
                                    __c__1 != null && __c__1.__isGet__(true);
                                }) {
                                    __select__ = false;
                                    {
                                        __c__1.__get__();
                                        {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L51"
                                            _errCh.__send__((null : go.Error));
                                        };
                                    };
                                };
                                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                                go._internal.internal.Async.tick();
                            };
                            __c__0.__reset__();
__c__1.__reset__();
                        };
                    };
                    a();
                }));
            };
            var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((6 : go.GoInt) + (_host.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            _b = (_b.__append__((5 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L58"
            if ((((@:checkr _d ?? throw "null pointer dereference").authMethods.length == (0 : go.GoInt)) || ((@:checkr _d ?? throw "null pointer dereference").authenticate == null) : Bool)) {
                _b = (_b.__append__((1 : go.GoUInt8), ((0 : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            } else {
                var _ams = (@:checkr _d ?? throw "null pointer dereference").authMethods;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L62"
                if (((_ams.length) > (255 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L63"
                    {
                        final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_(("too many authentication methods" : go.GoString)) };
                            _0 = __tmp__._0;
                            _ctxErr = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _ctxErr = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                _b = (_b.__append__((_ams.length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L66"
                if (_ams != null) for (__12 => _am in _ams) {
                    _b = (_b.__append__((_am : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L70"
            {
                {
                    var __tmp__ = _c.write(_b);
                    _ctxErr = @:tmpset0 __tmp__._1;
                };
                if (_ctxErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L71"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return { _0 : _0, _1 : _ctxErr };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L74"
            {
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_c, (_b.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _ctxErr = @:tmpset0 __tmp__._1;
                };
                if (_ctxErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L75"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return { _0 : _0, _1 : _ctxErr };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L77"
            if (_b[(0 : go.GoInt)] != ((5 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L78"
                {
                    final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_((("unexpected protocol version " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_b[(0 : go.GoInt)] : go.GoInt))?.__copy__() : go.GoString)?.__copy__()) };
                        _0 = __tmp__._0;
                        _ctxErr = __tmp__._1;
                        __tmp__;
                    };
                    _0 = __ret__._0;
                    _ctxErr = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _am = (_b[(1 : go.GoInt)] : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L81"
            if (_am == ((255 : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L82"
                {
                    final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_(("no acceptable authentication methods" : go.GoString)) };
                        _0 = __tmp__._0;
                        _ctxErr = __tmp__._1;
                        __tmp__;
                    };
                    _0 = __ret__._0;
                    _ctxErr = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L84"
            if ((@:checkr _d ?? throw "null pointer dereference").authenticate != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L85"
                {
                    _ctxErr = (@:checkr _d ?? throw "null pointer dereference").authenticate(_ctx, _c, _am);
                    if (_ctxErr != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L86"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return { _0 : _0, _1 : _ctxErr };
                        };
                    };
                };
            };
            _b = (_b.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _b = (_b.__append__((5 : go.GoUInt8), ((@:checkr _d ?? throw "null pointer dereference")._cmd : go.GoUInt8), (0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L92"
            {
                var _ip = (go._internal.net.Net_parseip.parseIP(_host?.__copy__()) : go._internal.net.Net_ip.IP);
                if (_ip != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L93"
                    {
                        var _ip4 = (_ip.to4() : go._internal.net.Net_ip.IP);
                        if (_ip4 != null) {
                            _b = (_b.__append__((1 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            _b = (_b.__append__(...(_ip4 : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        } else {
                            var _ip6 = (_ip.to16() : go._internal.net.Net_ip.IP);
                            if (_ip6 != null) {
                                _b = (_b.__append__((4 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                _b = (_b.__append__(...(_ip6 : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L100"
                                {
                                    final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_(("unknown address type" : go.GoString)) };
                                        _0 = __tmp__._0;
                                        _ctxErr = __tmp__._1;
                                        __tmp__;
                                    };
                                    _0 = __ret__._0;
                                    _ctxErr = __ret__._1;
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return __ret__;
                                };
                            };
                        };
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L103"
                    if (((_host.length) > (255 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L104"
                        {
                            final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_(("FQDN too long" : go.GoString)) };
                                _0 = __tmp__._0;
                                _ctxErr = __tmp__._1;
                                __tmp__;
                            };
                            _0 = __ret__._0;
                            _ctxErr = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    _b = (_b.__append__((3 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _b = (_b.__append__((_host.length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _b = (_b.__append__(...(_host : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                };
            };
            _b = (_b.__append__(((_port >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8), (_port : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L111"
            {
                {
                    var __tmp__ = _c.write(_b);
                    _ctxErr = @:tmpset0 __tmp__._1;
                };
                if (_ctxErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L112"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return { _0 : _0, _1 : _ctxErr };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L115"
            {
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_c, (_b.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _ctxErr = @:tmpset0 __tmp__._1;
                };
                if (_ctxErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L116"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return { _0 : _0, _1 : _ctxErr };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L118"
            if (_b[(0 : go.GoInt)] != ((5 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L119"
                {
                    final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_((("unexpected protocol version " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_b[(0 : go.GoInt)] : go.GoInt))?.__copy__() : go.GoString)?.__copy__()) };
                        _0 = __tmp__._0;
                        _ctxErr = __tmp__._1;
                        __tmp__;
                    };
                    _0 = __ret__._0;
                    _ctxErr = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L121"
            {
                var _cmdErr = (_b[(1 : go.GoInt)] : go._internal.net.http.Http_t_socksreply.T_socksReply);
                if (_cmdErr != ((0 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L122"
                    {
                        final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_((("unknown error " : go.GoString) + (_cmdErr.string() : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
                            _0 = __tmp__._0;
                            _ctxErr = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _ctxErr = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L124"
            if (_b[(2 : go.GoInt)] != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L125"
                {
                    final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_(("non-zero reserved field" : go.GoString)) };
                        _0 = __tmp__._0;
                        _ctxErr = __tmp__._1;
                        __tmp__;
                    };
                    _0 = __ret__._0;
                    _ctxErr = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _l = (2 : go.GoInt);
            var _a:go._internal.net.http.Http_t_socksaddr.T_socksAddr = ({} : go._internal.net.http.Http_t_socksaddr.T_socksAddr);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L129"
            {
                final __value__ = _b[(3 : go.GoInt)];
                if (__value__ == ((1 : go.GoUInt8))) {
                    _l = (_l + ((4 : go.GoInt)) : go.GoInt);
                    _a.iP = (new go.Slice<go.GoUInt8>((4 : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_ip.IP);
                } else if (__value__ == ((4 : go.GoUInt8))) {
                    _l = (_l + ((16 : go.GoInt)) : go.GoInt);
                    _a.iP = (new go.Slice<go.GoUInt8>((16 : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_ip.IP);
                } else if (__value__ == ((3 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L137"
                    {
                        var __tmp__ = go._internal.io.Io_readfull.readFull(_c, (_b.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>)), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L138"
                            {
                                final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : _err };
                                    _0 = __tmp__._0;
                                    _ctxErr = __tmp__._1;
                                    __tmp__;
                                };
                                _0 = __ret__._0;
                                _ctxErr = __ret__._1;
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
                    _l = (_l + ((_b[(0 : go.GoInt)] : go.GoInt)) : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L142"
                    {
                        final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : (null : go._internal.net.Net_addr.Addr), _1 : go._internal.errors.Errors_new_.new_((("unknown address type " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_b[(3 : go.GoInt)] : go.GoInt))?.__copy__() : go.GoString)?.__copy__()) };
                            _0 = __tmp__._0;
                            _ctxErr = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _ctxErr = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L144"
            if ((_b.capacity < _l : Bool)) {
                _b = (new go.Slice<go.GoUInt8>((_l : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            } else {
                _b = (_b.__slice__(0, _l) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L149"
            {
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_c, _b);
                    _ctxErr = @:tmpset0 __tmp__._1;
                };
                if (_ctxErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L150"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return { _0 : _0, _1 : _ctxErr };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L152"
            if (_a.iP != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L153"
                _a.iP.__copyTo__(_b);
            } else {
                _a.name = ((_b.__slice__(0, ((_b.length) - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
            };
            _a.port = (((_b[((_b.length) - (2 : go.GoInt) : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) | (_b[((_b.length) - (1 : go.GoInt) : go.GoInt)] : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L158"
            {
                final __ret__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_addr.Addr; var _1 : go.Error; } = { _0 : go.Go.asInterface((go.Go.setRef(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksaddrdott_socksaddr.__type__godot_internaldotnetdothttpdotHttp_t_socksaddrdotT_socksAddr })) : go.Ref<go._internal.net.http.Http_t_socksaddr.T_socksAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksaddrdott_socksaddr.__type__godot_internaldotnetdothttpdotHttp_t_socksaddrdotT_socksAddr })), _1 : (null : go.Error) };
                    _0 = __tmp__._0;
                    _ctxErr = __tmp__._1;
                    __tmp__;
                };
                _0 = __ret__._0;
                _ctxErr = __ret__._1;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : _0, _1 : _ctxErr };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : _0, _1 : _ctxErr };
            };
        };
    }
}
