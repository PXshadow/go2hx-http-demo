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
@:keep @:allow(go._internal.net.http.Http.T_mp4Sig_asInterface) class T_mp4Sig_static_extension {
    @:keep
    @:tdfield
    static public function _match( _:go._internal.net.http.Http_t_mp4sig.T_mp4Sig, _data:go.Slice<go.GoUInt8>, _firstNonWS:go.GoInt):go.GoString {
        @:recv var _:go._internal.net.http.Http_t_mp4sig.T_mp4Sig = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L268"
        if (((_data.length) < (12 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L269"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _boxSize = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_data.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L272"
        if ((((_data.length) < _boxSize : Bool) || ((_boxSize % (4 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L273"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L275"
        if (!go._internal.bytes.Bytes_equal.equal((_data.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), go._internal.net.http.Http__mp4ftype._mp4ftype)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L276"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L278"
        {
            var _st = (8 : go.GoInt);
            while ((_st < _boxSize : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L279"
                if (_st == ((12 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L281"
                    {
                        _st = (_st + ((4 : go.GoInt)) : go.GoInt);
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L283"
                if (go._internal.bytes.Bytes_equal.equal((_data.__slice__(_st, (_st + (3 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), go._internal.net.http.Http__mp4._mp4)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L284"
                    return ("video/mp4" : go.GoString);
                };
                _st = (_st + ((4 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/sniff.go#L287"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
}
