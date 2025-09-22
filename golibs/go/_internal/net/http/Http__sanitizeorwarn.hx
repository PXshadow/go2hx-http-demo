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
function _sanitizeOrWarn(_fieldName:go.GoString, _valid:go.GoUInt8 -> Bool, _v:go.GoString):go.GoString {
        var _ok = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L430"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_v.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L431"
                if (_valid(_v[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L432"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L434"
                go._internal.log.Log_printf.printf(("net/http: invalid byte %q in %s; dropping invalid bytes" : go.GoString), new go.AnyInterface(_v[(_i : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))), new go.AnyInterface(_fieldName, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
_ok = false;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L436"
                break;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L438"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L439"
            return _v?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (_v.length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L442"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_v.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L443"
                {
                    var _b = (_v[(_i : go.GoInt)] : go.GoUInt8);
                    if (_valid(_b)) {
                        _buf = (_buf.__append__(_b) : go.Slice<go.GoUInt8>);
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L447"
        return (_buf : go.GoString)?.__copy__();
    }
