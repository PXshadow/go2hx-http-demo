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
class T_conn_asInterface {
    @:keep
    public dynamic function file():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_0 __self__.value.file();
    @:keep
    public dynamic function setWriteBuffer(_bytes:go.GoInt):go.Error return @:_0 __self__.value.setWriteBuffer(_bytes);
    @:keep
    public dynamic function setReadBuffer(_bytes:go.GoInt):go.Error return @:_0 __self__.value.setReadBuffer(_bytes);
    @:keep
    public dynamic function setWriteDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_t);
    @:keep
    public dynamic function setReadDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_t);
    @:keep
    public dynamic function setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_t);
    @:keep
    public dynamic function remoteAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.remoteAddr();
    @:keep
    public dynamic function localAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.localAddr();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_b);
    @:keep
    public dynamic function read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_b);
    @:keep
    public dynamic function _ok():Bool return @:_0 __self__.value._ok();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_connpointer.T_connPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
