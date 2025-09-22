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
function _hexEscapeNonASCII(_s:go.GoString):go.GoString {
        var _newLen = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L78"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L79"
                if ((_s[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool)) {
                    _newLen = (_newLen + ((3 : go.GoInt)) : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L82"
                    _newLen++;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L85"
        if (_newLen == ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L86"
            return _s?.__copy__();
        };
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _newLen).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _pos:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L90"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L91"
                if ((_s[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L92"
                    if ((_pos < _i : Bool)) {
                        _b = (_b.__append__(...((_s.__slice__(_pos, _i) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    };
                    _b = (_b.__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _b = go._internal.strconv.Strconv_appendint.appendInt(_b, (_s[(_i : go.GoInt)] : go.GoInt64), (16 : go.GoInt));
                    _pos = (_i + (1 : go.GoInt) : go.GoInt);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L100"
        if ((_pos < (_s.length) : Bool)) {
            _b = (_b.__append__(...((_s.__slice__(_pos) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/http.go#L103"
        return (_b : go.GoString)?.__copy__();
    }
