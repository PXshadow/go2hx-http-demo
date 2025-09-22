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
function _appendSorted(_es:go.Slice<go._internal.net.http.Http_t_muxentry.T_muxEntry>, _e:go._internal.net.http.Http_t_muxentry.T_muxEntry):go.Slice<go._internal.net.http.Http_t_muxentry.T_muxEntry> {
        var _n = (_es.length : go.GoInt);
        var _i = (go._internal.sort.Sort_search.search(_n, function(_i:go.GoInt):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2550"
            return ((_es[(_i : go.GoInt)]._pattern.length) < (_e._pattern.length) : Bool);
        }) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2552"
        if (_i == (_n)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2553"
            return (_es.__append__(_e?.__copy__()) : go.Slice<go._internal.net.http.Http_t_muxentry.T_muxEntry>);
        };
        _es = (_es.__append__((new go._internal.net.http.Http_t_muxentry.T_muxEntry() : go._internal.net.http.Http_t_muxentry.T_muxEntry)) : go.Slice<go._internal.net.http.Http_t_muxentry.T_muxEntry>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2557"
        (_es.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go._internal.net.http.Http_t_muxentry.T_muxEntry>).__copyTo__((_es.__slice__(_i) : go.Slice<go._internal.net.http.Http_t_muxentry.T_muxEntry>));
        _es[(_i : go.GoInt)] = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2559"
        return _es;
    }
