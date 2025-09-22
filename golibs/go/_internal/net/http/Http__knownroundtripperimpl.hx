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
function _knownRoundTripperImpl(_rt:go._internal.net.http.Http_roundtripper.RoundTripper, _req:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L322"
        {
            final __type__ = _rt;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_transportdottransport.__type__godot_internaldotnetdothttpdotHttp_transportdotTransport }))) {
                var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_transport.Transport>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_transport.Transport>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_transport.Transport>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L324"
                {
                    var _altRT = (_t._alternateRoundTripper(_req) : go._internal.net.http.Http_roundtripper.RoundTripper);
                    if (_altRT != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L325"
                        return go._internal.net.http.Http__knownroundtripperimpl._knownRoundTripperImpl(_altRT, _req);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L327"
                return true;
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportdott_http2transport.__type__godot_internaldotnetdothttpdotHttp_t_http2transportdotT_http2Transport })) || go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2nodialh2roundtripperdott_http2nodialh2roundtripper.__type__godot_internaldotnetdothttpdotHttp_t_http2nodialh2roundtripperdotT_http2noDialH2RoundTripper)) {
                var _t:go._internal.net.http.Http_roundtripper.RoundTripper = __type__ == null ? (null : go._internal.net.http.Http_roundtripper.RoundTripper) : cast __type__;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L329"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L337"
        if ((go._internal.reflect.Reflect_typeof.typeOf(({
            final __t__ = _rt;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })).string() : go.GoString) == (("*http2.Transport" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L338"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L340"
        return false;
    }
