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
function _mapOpenError(_originalErr:go.Error, _name:go.GoString, _sep:go.GoInt32, _stat:go.GoString -> { var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; }):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L50"
        if ((go._internal.errors.Errors_is_.is_(_originalErr, go._internal.io.fs.Fs_errnotexist.errNotExist) || go._internal.errors.Errors_is_.is_(_originalErr, go._internal.io.fs.Fs_errpermission.errPermission) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L51"
            return _originalErr;
        };
        var _parts = go._internal.strings.Strings_split.split(_name?.__copy__(), (_sep : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L55"
        if (_parts != null) for (_i => _ in _parts) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L56"
            if (_parts[(_i : go.GoInt)] == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L57"
                continue;
            };
            var __tmp__ = _stat(go._internal.strings.Strings_join.join((_parts.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoString>), (_sep : go.GoString)?.__copy__())?.__copy__()), _fi:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L60"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L61"
                return _originalErr;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L63"
            if (!_fi.isDir()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L64"
                return go._internal.io.fs.Fs_errnotexist.errNotExist;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L67"
        return _originalErr;
    }
