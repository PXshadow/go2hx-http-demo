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
@:keep @:allow(go._internal.net.http.Http.Dir_asInterface) class Dir_static_extension {
    @:keep
    @:tdfield
    static public function open( _d:go._internal.net.http.Http_dir.Dir, _name:go.GoString):{ var _0 : go._internal.net.http.Http_file.File; var _1 : go.Error; } {
        @:recv var _d:go._internal.net.http.Http_dir.Dir = _d;
        var __tmp__ = go._internal.internal.safefilepath.Safefilepath_fromfs.fromFS(go._internal.path.Path_clean.clean((("/" : go.GoString) + _name?.__copy__() : go.GoString)?.__copy__())?.__copy__()), _path:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L74"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L75"
            return { _0 : (null : go._internal.net.http.Http_file.File), _1 : go._internal.errors.Errors_new_.new_(("http: invalid or unsafe file path" : go.GoString)) };
        };
        var _dir = ((_d : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L78"
        if (_dir == ((go.Go.str() : go.GoString))) {
            _dir = ("." : go.GoString);
        };
        var _fullName = (go._internal.path.filepath.Filepath_join.join(_dir?.__copy__(), _path?.__copy__())?.__copy__() : go.GoString);
        var __tmp__ = go._internal.os.Os_open.open(_fullName?.__copy__()), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L83"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L84"
            return { _0 : (null : go._internal.net.http.Http_file.File), _1 : go._internal.net.http.Http__mapopenerror._mapOpenError(_err, _fullName?.__copy__(), (47 : go.GoInt32), go._internal.os.Os_stat.stat) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L86"
        return { _0 : go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })), _1 : (null : go.Error) };
    }
}
