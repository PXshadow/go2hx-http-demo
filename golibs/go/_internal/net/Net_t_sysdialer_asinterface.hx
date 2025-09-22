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
class T_sysDialer_asInterface {
    @:keep
    public dynamic function _dialUnix(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>, _raddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } return @:_0 __self__.value._dialUnix(_ctx, _laddr, _raddr);
    @:keep
    public dynamic function _dialUDP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>, _raddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } return @:_0 __self__.value._dialUDP(_ctx, _laddr, _raddr);
    @:keep
    public dynamic function _doDialTCPProto(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _raddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _proto:go.GoInt):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } return @:_0 __self__.value._doDialTCPProto(_ctx, _laddr, _raddr, _proto);
    @:keep
    public dynamic function _doDialTCP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _raddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } return @:_0 __self__.value._doDialTCP(_ctx, _laddr, _raddr);
    @:keep
    public dynamic function _dialTCP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _raddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } return @:_0 __self__.value._dialTCP(_ctx, _laddr, _raddr);
    @:keep
    public dynamic function _dialMPTCP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _raddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } return @:_0 __self__.value._dialMPTCP(_ctx, _laddr, _raddr);
    @:keep
    public dynamic function _dialIP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>, _raddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.Ref<go._internal.net.Net_ipconn.IPConn>; var _1 : go.Error; } return @:_0 __self__.value._dialIP(_ctx, _laddr, _raddr);
    @:keep
    public dynamic function _dialSingle(_ctx:go._internal.context.Context_context.Context, _ra:go._internal.net.Net_addr.Addr):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value._dialSingle(_ctx, _ra);
    @:keep
    public dynamic function _dialSerial(_ctx:go._internal.context.Context_context.Context, _ras:go._internal.net.Net_t_addrlist.T_addrList):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value._dialSerial(_ctx, _ras);
    @:keep
    public dynamic function _dialParallel(_ctx:go._internal.context.Context_context.Context, _primaries:go._internal.net.Net_t_addrlist.T_addrList, _fallbacks:go._internal.net.Net_t_addrlist.T_addrList):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value._dialParallel(_ctx, _primaries, _fallbacks);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _resolver():go.Ref<go._internal.net.Net_resolver.Resolver> return @:_0 __self__.value._resolver();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _fallbackDelay():go._internal.time.Time_duration.Duration return @:_0 __self__.value._fallbackDelay();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _dualStack():Bool return @:_0 __self__.value._dualStack();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _deadline(_0:go._internal.context.Context_context.Context, _1:go._internal.time.Time_time.Time):go._internal.time.Time_time.Time return @:_0 __self__.value._deadline(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setMultipathTCP(_0:Bool):Void @:_0 __self__.value.setMultipathTCP(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function multipathTCP():Bool return @:_0 __self__.value.multipathTCP();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function dialContext(_0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value.dialContext(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function dial(_0:go.GoString, _1:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value.dial(_0, _1);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_sysdialerpointer.T_sysDialerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
