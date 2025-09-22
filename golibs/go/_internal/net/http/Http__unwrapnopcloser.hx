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
function _unwrapNopCloser(_r:go._internal.io.Io_reader.Reader):{ var _0 : go._internal.io.Io_reader.Reader; var _1 : Bool; } {
        var _underlyingReader = (null : go._internal.io.Io_reader.Reader), _isNopCloser = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1086"
        {
            final __value__ = go._internal.reflect.Reflect_typeof.typeOf(({
                final __t__ = _r;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
            if ((__value__.string() : String) == (go._internal.net.http.Http__nopclosertype._nopCloserType.string() : String) || (__value__.string() : String) == (go._internal.net.http.Http__nopcloserwritertotype._nopCloserWriterToType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1088"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.io.Io_reader.Reader; var _1 : Bool; } = { _0 : (go.Go.typeAssert(go._internal.reflect.Reflect_valueof.valueOf(({
                        final __t__ = _r;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })).field((0 : go.GoInt)).interface_(), _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader) : go._internal.io.Io_reader.Reader), _1 : true };
                    _underlyingReader = __tmp__._0;
                    _isNopCloser = __tmp__._1;
                    __tmp__;
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1090"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.io.Io_reader.Reader; var _1 : Bool; } = { _0 : (null : go._internal.io.Io_reader.Reader), _1 : false };
                    _underlyingReader = __tmp__._0;
                    _isNopCloser = __tmp__._1;
                    __tmp__;
                };
            };
        };
    }
