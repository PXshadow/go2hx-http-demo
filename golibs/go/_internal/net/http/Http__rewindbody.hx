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
function _rewindBody(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } {
        var _rewound = (null : go.Ref<go._internal.net.http.Http_request.Request>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L679"
        if ((((@:checkr _req ?? throw "null pointer dereference").body == null || ({
            final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody))) : Bool) || ((!(@:checkr (go.Go.typeAssert(({
            final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>) ?? throw "null pointer dereference")._didRead && !(@:checkr (go.Go.typeAssert(({
            final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>) ?? throw "null pointer dereference")._didClose : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L680"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : _req, _1 : (null : go.Error) };
                _rewound = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L682"
        if (!(@:checkr (go.Go.typeAssert(({
            final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>) ?? throw "null pointer dereference")._didClose) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L683"
            _req._closeBody();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L685"
        if ((@:checkr _req ?? throw "null pointer dereference").getBody == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L686"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__errcannotrewind._errCannotRewind };
                _rewound = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = (@:checkr _req ?? throw "null pointer dereference").getBody(), _body:go._internal.io.Io_readcloser.ReadCloser = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L689"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L690"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                _rewound = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _newReq = ((_req : go._internal.net.http.Http_request.Request)?.__copy__() : go._internal.net.http.Http_request.Request);
        _newReq.body = go.Go.asInterface((go.Go.setRef(({ readCloser : _body } : go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L694"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : (go.Go.setRef(_newReq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>), _1 : (null : go.Error) };
            _rewound = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
