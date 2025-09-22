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
function _http2isClosedConnError(_err:go.Error):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4545"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4546"
            return false;
        };
        var _str = (_err.error()?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4553"
        if (go._internal.strings.Strings_contains.contains(_str?.__copy__(), ("use of closed network connection" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4554"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4561"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4562"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.net.Net_operror.OpError>), _1 : false };
                }, _oe = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && ((@:checkr _oe ?? throw "null pointer dereference").op == ("read" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4563"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = (@:checkr _oe ?? throw "null pointer dereference").err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_syscallerrordotsyscallerror.__type__godot_internaldotosdotOs_syscallerrordotSyscallError })) : go.Ref<go._internal.os.Os_syscallerror.SyscallError>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.os.Os_syscallerror.SyscallError>), _1 : false };
                        }, _se = __tmp__._0, _ok = __tmp__._1;
                        if ((_ok && ((@:checkr _se ?? throw "null pointer dereference").syscall == ("wsarecv" : go.GoString)) : Bool)) {
                            {};
                            {};
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4566"
                            {
                                var _n = (go._internal.net.http.Http__http2errno._http2errno((@:checkr _se ?? throw "null pointer dereference").err) : go.GoUIntptr);
                                if (((_n == (new go.GoUIntptr(10054) : go.GoUIntptr)) || (_n == (new go.GoUIntptr(10053) : go.GoUIntptr)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4567"
                                    return true;
                                };
                            };
                        };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4572"
        return false;
    }
