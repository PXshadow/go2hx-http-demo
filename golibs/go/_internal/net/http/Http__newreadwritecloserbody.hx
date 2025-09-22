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
function _newReadWriteCloserBody(_br:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _rwc:go._internal.io.Io_readwritecloser.ReadWriteCloser):go._internal.io.Io_readwritecloser.ReadWriteCloser {
        var _body = (go.Go.setRef(({ readWriteCloser : _rwc } : go._internal.net.http.Http_t_readwritecloserbody.T_readWriteCloserBody), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readwritecloserbodydott_readwritecloserbody.__type__godot_internaldotnetdothttpdotHttp_t_readwritecloserbodydotT_readWriteCloserBody })) : go.Ref<go._internal.net.http.Http_t_readwritecloserbody.T_readWriteCloserBody>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2378"
        if (_br.buffered() != ((0 : go.GoInt))) {
            (@:checkr _body ?? throw "null pointer dereference")._br = _br;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2381"
        return go.Go.asInterface(_body, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readwritecloserbodydott_readwritecloserbody.__type__godot_internaldotnetdothttpdotHttp_t_readwritecloserbodydotT_readWriteCloserBody }));
    }
