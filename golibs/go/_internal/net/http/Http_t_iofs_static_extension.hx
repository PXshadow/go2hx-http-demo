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
@:keep @:allow(go._internal.net.http.Http.T_ioFS_asInterface) class T_ioFS_static_extension {
    @:keep
    @:tdfield
    static public function open( _f:go._internal.net.http.Http_t_iofs.T_ioFS, _name:go.GoString):{ var _0 : go._internal.net.http.Http_file.File; var _1 : go.Error; } {
        @:recv var _f:go._internal.net.http.Http_t_iofs.T_ioFS = _f?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L771"
        if (_name == (("/" : go.GoString))) {
            _name = ("." : go.GoString);
        } else {
            _name = go._internal.strings.Strings_trimprefix.trimPrefix(_name?.__copy__(), ("/" : go.GoString))?.__copy__();
        };
        var __tmp__ = _f._fsys.open(_name?.__copy__()), _file:go._internal.io.fs.Fs_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L777"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L778"
            return { _0 : (null : go._internal.net.http.Http_file.File), _1 : go._internal.net.http.Http__mapopenerror._mapOpenError(_err, _name?.__copy__(), (47 : go.GoInt32), function(_path:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L779"
                return go._internal.io.fs.Fs_stat.stat(_f._fsys, _path?.__copy__());
            }) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L782"
        return { _0 : go.Go.asInterface((new go._internal.net.http.Http_t_iofile.T_ioFile(_file) : go._internal.net.http.Http_t_iofile.T_ioFile), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_iofiledott_iofile.__type__godot_internaldotnetdothttpdotHttp_t_iofiledotT_ioFile), _1 : (null : go.Error) };
    }
}
