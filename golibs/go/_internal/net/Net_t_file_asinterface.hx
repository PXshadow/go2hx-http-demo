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
class T_file_asInterface {
    @:keep
    public dynamic function _stat():{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } return @:_0 __self__.value._stat();
    @:keep
    public dynamic function _readLine():{ var _0 : go.GoString; var _1 : Bool; } return @:_0 __self__.value._readLine();
    @:keep
    public dynamic function _getLineFromData():{ var _0 : go.GoString; var _1 : Bool; } return @:_0 __self__.value._getLineFromData();
    @:keep
    public dynamic function _close():Void @:_0 __self__.value._close();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_filepointer.T_filePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
