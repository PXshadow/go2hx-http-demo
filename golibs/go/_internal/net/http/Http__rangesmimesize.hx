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
function _rangesMIMESize(_ranges:go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>, _contentType:go.GoString, _contentSize:go.GoInt64):go.GoInt64 {
        var _encSize = (0 : go.GoInt64);
        var _w:go._internal.net.http.Http_t_countingwriter.T_countingWriter = ((0 : go.GoInt64) : go._internal.net.http.Http_t_countingwriter.T_countingWriter), _w__pointer__ = go.Go.pointer(_w);
        var _mw = go._internal.mime.multipart.Multipart_newwriter.newWriter(go.Go.asInterface(_w__pointer__, go._internal.internal.reflect.GoType.pointerType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_countingwriterdott_countingwriter.__type__godot_internaldotnetdothttpdotHttp_t_countingwriterdotT_countingWriter })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L974"
        if (_ranges != null) for (__12 => _ra in _ranges) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L975"
            _mw.createPart(_ra._mimeHeader(_contentType?.__copy__(), _contentSize));
            _encSize = (_encSize + (_ra._length) : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L978"
        _mw.close();
        _encSize = (_encSize + ((_w : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L980"
        return _encSize;
    }
