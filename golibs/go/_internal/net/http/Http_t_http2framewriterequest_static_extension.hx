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
@:keep @:allow(go._internal.net.http.Http.T_http2FrameWriteRequest_asInterface) class T_http2FrameWriteRequest_static_extension {
    @:keep
    @:tdfield
    static public function _replyToWriter( _wr:go.Ref<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>, _err:go.Error):Void {
        @:recv var _wr:go.Ref<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest> = _wr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10792"
        if ((@:checkr _wr ?? throw "null pointer dereference")._done == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10793"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10795"
        {
            var __select__ = true;
            var __c__0 = (@:checkr _wr ?? throw "null pointer dereference")._done;
            while (__select__) {
                if ((@:checkr _wr ?? throw "null pointer dereference")._done != null && __c__0.__isSend__(true)) {
                    __select__ = false;
                    {
                        __c__0.__send__(_err);
                        {};
                    };
                } else {
                    __select__ = false;
                    {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10798"
                        throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("unbuffered done channel passed in for type %T" : go.GoString), ({
                            final __t__ = (@:checkr _wr ?? throw "null pointer dereference")._write;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
        };
        (@:checkr _wr ?? throw "null pointer dereference")._write = (null : go._internal.net.http.Http_t_http2writeframer.T_http2writeFramer);
    }
    @:keep
    @:tdfield
    static public function string( _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):go.GoString {
        @:recv var _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = _wr?.__copy__();
        var _des:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10781"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _wr._write;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_stringerdotstringer.__type__godot_internaldotfmtdotFmt_stringerdotStringer) : go._internal.fmt.Fmt_stringer.Stringer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.fmt.Fmt_stringer.Stringer), _1 : false };
            }, _s = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                _des = (_s.string() : go.GoString)?.__copy__();
            } else {
                _des = go._internal.fmt.Fmt_sprintf.sprintf(("%T" : go.GoString), ({
                    final __t__ = _wr._write;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10786"
        return go._internal.fmt.Fmt_sprintf.sprintf(("[FrameWriteRequest stream=%d, ch=%v, writer=%v]" : go.GoString), new go.AnyInterface(_wr.streamID(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))), new go.AnyInterface(_wr._done != null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(bool_kind))), new go.AnyInterface(_des, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function consume( _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest, _n:go.GoInt32):{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _2 : go.GoInt; } {
        @:recv var _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = _wr?.__copy__();
        var _empty:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = ({} : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _wr._write;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData })) : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>), _1 : false };
        }, _wd = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10729"
        if ((!_ok || ((@:checkr _wd ?? throw "null pointer dereference")._p.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10730"
            return { _0 : _wr?.__copy__(), _1 : _empty?.__copy__(), _2 : (1 : go.GoInt) };
        };
        var _allowed = ((@:checkr _wr._stream ?? throw "null pointer dereference")._flow._available() : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10735"
        if ((_n < _allowed : Bool)) {
            _allowed = _n;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10738"
        if (((@:checkr (@:checkr _wr._stream ?? throw "null pointer dereference")._sc ?? throw "null pointer dereference")._maxFrameSize < _allowed : Bool)) {
            _allowed = (@:checkr (@:checkr _wr._stream ?? throw "null pointer dereference")._sc ?? throw "null pointer dereference")._maxFrameSize;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10741"
        if ((_allowed <= (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10742"
            return { _0 : _empty?.__copy__(), _1 : _empty?.__copy__(), _2 : (0 : go.GoInt) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10744"
        if ((((@:checkr _wd ?? throw "null pointer dereference")._p.length) > (_allowed : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10745"
            (@:checkr _wr._stream ?? throw "null pointer dereference")._flow._take(_allowed);
            var _consumed = ({ _stream : _wr._stream, _write : go.Go.asInterface((go.Go.setRef(({ _streamID : (@:checkr _wd ?? throw "null pointer dereference")._streamID, _p : ((@:checkr _wd ?? throw "null pointer dereference")._p.__slice__(0, _allowed) : go.Slice<go.GoUInt8>), _endStream : false } : go._internal.net.http.Http_t_http2writedata.T_http2writeData), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData })) : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData })), _done : (null : go.Chan<go.Error>) } : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest);
            var _rest = ({ _stream : _wr._stream, _write : go.Go.asInterface((go.Go.setRef(({ _streamID : (@:checkr _wd ?? throw "null pointer dereference")._streamID, _p : ((@:checkr _wd ?? throw "null pointer dereference")._p.__slice__(_allowed) : go.Slice<go.GoUInt8>), _endStream : (@:checkr _wd ?? throw "null pointer dereference")._endStream } : go._internal.net.http.Http_t_http2writedata.T_http2writeData), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData })) : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData })), _done : _wr._done } : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10769"
            return { _0 : _consumed?.__copy__(), _1 : _rest?.__copy__(), _2 : (2 : go.GoInt) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10774"
        (@:checkr _wr._stream ?? throw "null pointer dereference")._flow._take(((@:checkr _wd ?? throw "null pointer dereference")._p.length : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10775"
        return { _0 : _wr?.__copy__(), _1 : _empty?.__copy__(), _2 : (1 : go.GoInt) };
    }
    @:keep
    @:tdfield
    static public function dataSize( _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):go.GoInt {
        @:recv var _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = _wr?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10708"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _wr._write;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writedatadott_http2writedata.__type__godot_internaldotnetdothttpdotHttp_t_http2writedatadotT_http2writeData })) : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>), _1 : false };
            }, _wd = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10709"
                return ((@:checkr _wd ?? throw "null pointer dereference")._p.length);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10711"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _isControl( _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Bool {
        @:recv var _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = _wr?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10702"
        return ({
            final value = _wr._stream;
            (value == null || (value : Dynamic).__nil__);
        });
    }
    @:keep
    @:tdfield
    static public function streamID( _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):go.GoUInt32 {
        @:recv var _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = _wr?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10686"
        if (({
            final value = _wr._stream;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10687"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _wr._write;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _1 : true };
                } catch(__exception__) {
                    { _0 : ({} : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _1 : false };
                }, _se = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10692"
                    return _se.streamID;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10694"
            return (0u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10696"
        return (@:checkr _wr._stream ?? throw "null pointer dereference")._id;
    }
}
