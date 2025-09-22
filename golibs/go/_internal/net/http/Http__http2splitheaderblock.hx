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
function _http2splitHeaderBlock(_ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext, _headerBlock:go.Slice<go.GoUInt8>, _fn:(go._internal.net.http.Http_t_http2writecontext.T_http2writeContext, go.Slice<go.GoUInt8>, Bool, Bool) -> go.Error):go.Error {
        {};
        var _first = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10418"
        while (((_headerBlock.length) > (0 : go.GoInt) : Bool)) {
            var _frag = _headerBlock;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10420"
            if (((_frag.length) > (16384 : go.GoInt) : Bool)) {
                _frag = (_frag.__slice__(0, (16384 : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
            _headerBlock = (_headerBlock.__slice__((_frag.length)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10424"
            {
                var _err = (_fn(_ctx, _frag, _first, (_headerBlock.length) == ((0 : go.GoInt))) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10425"
                    return _err;
                };
            };
            _first = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10429"
        return (null : go.Error);
    }
