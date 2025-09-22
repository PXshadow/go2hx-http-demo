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
function _http2ReadFrameHeader(_r:go._internal.io.Io_reader.Reader):{ var _0 : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _bufp = (go.Go.typeAssert(go._internal.net.http.Http__http2fhbytes._http2fhBytes.get(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>);
            {
                var _a0 = _bufp;
                final __f__ = go._internal.net.http.Http__http2fhbytes._http2fhBytes.put;
                __deferstack__.unshift({ ran : false, f : () -> __f__(new go.AnyInterface(_a0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })))) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1631"
            {
                final __ret__:{ var _0 : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader; var _1 : go.Error; } = go._internal.net.http.Http__http2readframeheader._http2readFrameHeader((_bufp : go.Slice<go.GoUInt8>), _r);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : ({} : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : ({} : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader), _1 : (null : go.Error) };
            };
        };
    }
function _http2readFrameHeader(_buf:go.Slice<go.GoUInt8>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader; var _1 : go.Error; } {
        var __tmp__ = go._internal.io.Io_readfull.readFull(_r, (_buf.__slice__(0, (9 : go.GoInt)) : go.Slice<go.GoUInt8>)), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1636"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1637"
            return { _0 : (new go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader() : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1639"
        return { _0 : ({ length_ : (((((_buf[(0 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) | ((_buf[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_buf[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32)), type : (_buf[(3 : go.GoInt)] : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), flags : (_buf[(4 : go.GoInt)] : go._internal.net.http.Http_t_http2flags.T_http2Flags), streamID : (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_buf.__slice__((5 : go.GoInt)) : go.Slice<go.GoUInt8>)) & (2147483647u32 : go.GoUInt32) : go.GoUInt32), _valid : true } : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader), _1 : (null : go.Error) };
    }
