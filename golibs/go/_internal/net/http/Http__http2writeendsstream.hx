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
function _http2writeEndsStream(_w:go._internal.net.http.Http_t_http2writeframer.T_http2writeFramer):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10304"
        {
            final __type__ = _w;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData }))) {
                var _v:go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10306"
                return (@:checkr _v ?? throw "null pointer dereference")._endStream;
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeresheadersdott_http2writeresheaders.__type__godot_internaldotnetdothttpdotHttp_t_http2writeresheadersdotT_http2writeResHeaders }))) {
                var _v:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10308"
                return (@:checkr _v ?? throw "null pointer dereference")._endStream;
            } else if (__type__ == null) {
                var _v:go.AnyInterface = __type__ == null ? (null : go.AnyInterface) : cast __type__;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10313"
                throw new go.AnyInterface(("writeEndsStream called on nil writeFramer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10315"
        return false;
    }
