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
class T_sysListener_asInterface {
    @:keep
    public dynamic function _listenUnixgram(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } return @:_0 __self__.value._listenUnixgram(_ctx, _laddr);
    @:keep
    public dynamic function _listenUnix(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixlistener.UnixListener>; var _1 : go.Error; } return @:_0 __self__.value._listenUnix(_ctx, _laddr);
    @:keep
    public dynamic function _listenMulticastUDP(_ctx:go._internal.context.Context_context.Context, _ifi:go.Ref<go._internal.net.Net_interface.Interface>, _gaddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } return @:_0 __self__.value._listenMulticastUDP(_ctx, _ifi, _gaddr);
    @:keep
    public dynamic function _listenUDP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } return @:_0 __self__.value._listenUDP(_ctx, _laddr);
    @:keep
    public dynamic function _listenTCPProto(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _proto:go.GoInt):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } return @:_0 __self__.value._listenTCPProto(_ctx, _laddr, _proto);
    @:keep
    public dynamic function _listenTCP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } return @:_0 __self__.value._listenTCP(_ctx, _laddr);
    @:keep
    public dynamic function _listenMPTCP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } return @:_0 __self__.value._listenMPTCP(_ctx, _laddr);
    @:keep
    public dynamic function _listenIP(_ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.Ref<go._internal.net.Net_ipconn.IPConn>; var _1 : go.Error; } return @:_0 __self__.value._listenIP(_ctx, _laddr);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setMultipathTCP(_0:Bool):Void @:_0 __self__.value.setMultipathTCP(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function multipathTCP():Bool return @:_0 __self__.value.multipathTCP();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function listenPacket(_0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } return @:_0 __self__.value.listenPacket(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function listen(_0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } return @:_0 __self__.value.listen(_0, _1, _2);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_syslistenerpointer.T_sysListenerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
