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
class T_nsswitchConfig_asInterface {
    @:keep
    public dynamic function _releaseSema():Void @:_0 __self__.value._releaseSema();
    @:keep
    public dynamic function _tryAcquireSema():Bool return @:_0 __self__.value._tryAcquireSema();
    @:keep
    public dynamic function _acquireSema():Void @:_0 __self__.value._acquireSema();
    @:keep
    public dynamic function _tryUpdate():Void @:_0 __self__.value._tryUpdate();
    @:keep
    public dynamic function _init():Void @:_0 __self__.value._init();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_nsswitchconfigpointer.T_nsswitchConfigPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
