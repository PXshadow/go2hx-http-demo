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
class UnixListener_asInterface {
    @:keep
    public dynamic function setUnlinkOnClose(_unlink:Bool):Void @:_0 __self__.value.setUnlinkOnClose(_unlink);
    @:keep
    public dynamic function _file():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_0 __self__.value._file();
    @:keep
    public dynamic function _close():go.Error return @:_0 __self__.value._close();
    @:keep
    public dynamic function _accept():{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } return @:_0 __self__.value._accept();
    @:keep
    public dynamic function file():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_0 __self__.value.file();
    @:keep
    public dynamic function setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_t);
    @:keep
    public dynamic function addr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.addr();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function accept():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value.accept();
    @:keep
    public dynamic function acceptUnix():{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } return @:_0 __self__.value.acceptUnix();
    @:keep
    public dynamic function syscallConn():{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } return @:_0 __self__.value.syscallConn();
    @:keep
    public dynamic function _ok():Bool return @:_0 __self__.value._ok();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_unixlistenerpointer.UnixListenerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
