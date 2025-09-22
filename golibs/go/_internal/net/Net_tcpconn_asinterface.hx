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
class TCPConn_asInterface {
    @:keep
    public dynamic function _readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value._readFrom(_r);
    @:keep
    public dynamic function multipathTCP():{ var _0 : Bool; var _1 : go.Error; } return @:_0 __self__.value.multipathTCP();
    @:keep
    public dynamic function setNoDelay(_noDelay:Bool):go.Error return @:_0 __self__.value.setNoDelay(_noDelay);
    @:keep
    public dynamic function setKeepAlivePeriod(_d:go._internal.time.Time_duration.Duration):go.Error return @:_0 __self__.value.setKeepAlivePeriod(_d);
    @:keep
    public dynamic function setKeepAlive(_keepalive:Bool):go.Error return @:_0 __self__.value.setKeepAlive(_keepalive);
    @:keep
    public dynamic function setLinger(_sec:go.GoInt):go.Error return @:_0 __self__.value.setLinger(_sec);
    @:keep
    public dynamic function closeWrite():go.Error return @:_0 __self__.value.closeWrite();
    @:keep
    public dynamic function closeRead():go.Error return @:_0 __self__.value.closeRead();
    @:keep
    public dynamic function readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.readFrom(_r);
    @:keep
    public dynamic function syscallConn():{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } return @:_0 __self__.value.syscallConn();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _ok():Bool return @:_0 __self__.value._ok();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setWriteDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setWriteBuffer(_0:go.GoInt):go.Error return @:_0 __self__.value.setWriteBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setReadDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setReadBuffer(_0:go.GoInt):go.Error return @:_0 __self__.value.setReadBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function remoteAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function localAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function file():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_0 __self__.value.file();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_tcpconnpointer.TCPConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
