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
function _setupRewindBody(_req:go.Ref<go._internal.net.http.Http_request.Request>):go.Ref<go._internal.net.http.Http_request.Request> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L666"
        if ((((@:checkr _req ?? throw "null pointer dereference").body == null) || (({
            final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody))) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L667"
            return _req;
        };
        var _newReq = ((_req : go._internal.net.http.Http_request.Request)?.__copy__() : go._internal.net.http.Http_request.Request);
        _newReq.body = go.Go.asInterface((go.Go.setRef(({ readCloser : (@:checkr _req ?? throw "null pointer dereference").body } : go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L671"
        return (go.Go.setRef(_newReq, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
    }
