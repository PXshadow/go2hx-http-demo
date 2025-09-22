package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.net.Net.Buffers_asInterface) class Buffers_static_extension {
    @:keep
    @:tdfield
    static public function _consume( _v:go.Ref<go._internal.net.Net_buffers.Buffers>, _n:go.GoInt64):Void {
        @:recv var _v:go.Ref<go._internal.net.Net_buffers.Buffers> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L757"
        while ((((_v : go._internal.net.Net_buffers.Buffers).length) > (0 : go.GoInt) : Bool)) {
            var _ln0 = (((_v : go._internal.net.Net_buffers.Buffers))[(0 : go.GoInt)].length : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L759"
            if ((_ln0 > _n : Bool)) {
                ((_v : go._internal.net.Net_buffers.Buffers))[(0 : go.GoInt)] = (((_v : go._internal.net.Net_buffers.Buffers))[(0 : go.GoInt)].__slice__(_n) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L761"
                return;
            };
            _n = (_n - (_ln0) : go.GoInt64);
            ((_v : go._internal.net.Net_buffers.Buffers))[(0 : go.GoInt)] = (null : go.Slice<go.GoUInt8>);
            @:_1 (_v : go._internal.net.Net_buffers.Buffers).__setData__((((_v : go._internal.net.Net_buffers.Buffers)).__slice__((1 : go.GoInt)) : go._internal.net.Net_buffers.Buffers));
        };
    }
    @:keep
    @:tdfield
    static public function read( _v:go.Ref<go._internal.net.Net_buffers.Buffers>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _v:go.Ref<go._internal.net.Net_buffers.Buffers> = _v;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L744"
        while ((((_p.length) > (0 : go.GoInt) : Bool) && (((_v : go._internal.net.Net_buffers.Buffers).length) > (0 : go.GoInt) : Bool) : Bool)) {
            var _n0 = (_p.__copyTo__(((_v : go._internal.net.Net_buffers.Buffers))[(0 : go.GoInt)]) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L746"
            _v._consume((_n0 : go.GoInt64));
            _p = (_p.__slice__(_n0) : go.Slice<go.GoUInt8>);
            _n = (_n + (_n0) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L750"
        if (((_v : go._internal.net.Net_buffers.Buffers).length) == ((0 : go.GoInt))) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L753"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function writeTo( _v:go.Ref<go._internal.net.Net_buffers.Buffers>, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _v:go.Ref<go._internal.net.Net_buffers.Buffers> = _v;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L722"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_bufferswriterdott_bufferswriter.__type__godot_internaldotnetdotNet_t_bufferswriterdotT_buffersWriter) : go._internal.net.Net_t_bufferswriter.T_buffersWriter), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.Net_t_bufferswriter.T_buffersWriter), _1 : false };
            }, _wv = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L723"
                return _wv._writeBuffers(_v);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L725"
        if ((_v : go._internal.net.Net_buffers.Buffers) != null) for (__3 => _b in (_v : go._internal.net.Net_buffers.Buffers)) {
            var __tmp__ = _w.write(_b), _nb:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            _n = (_n + ((_nb : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L728"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L729"
                _v._consume(_n);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L730"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L733"
        _v._consume(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L734"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
