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
@:structInit @:using(go._internal.net.Net_t_netfd_static_extension.T_netFD_static_extension) @:using(go._internal.net.Net_t_netfd_static_extension.T_netFD_static_extension) class T_netFD {
    @:embedded
    public var _fakeNetFD : go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = (null : go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>);
    public var _family : go.GoInt = 0;
    public var _sotype : go.GoInt = 0;
    public var _net : go.GoString = "";
    public var _laddr : go._internal.net.Net_addr.Addr = (null : go._internal.net.Net_addr.Addr);
    public var _raddr : go._internal.net.Net_addr.Addr = (null : go._internal.net.Net_addr.Addr);
    public var _pfd : go._internal.internal.poll.Poll_fd.FD = ({} : go._internal.internal.poll.Poll_fd.FD);
    public var _isConnected : Bool = false;
    public function new(?_fakeNetFD:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, ?_family:go.GoInt, ?_sotype:go.GoInt, ?_net:go.GoString, ?_laddr:go._internal.net.Net_addr.Addr, ?_raddr:go._internal.net.Net_addr.Addr, ?_pfd:go._internal.internal.poll.Poll_fd.FD, ?_isConnected:Bool) {
        if (_fakeNetFD != null) this._fakeNetFD = _fakeNetFD;
        if (_family != null) this._family = _family;
        if (_sotype != null) this._sotype = _sotype;
        if (_net != null) this._net = _net;
        if (_laddr != null) this._laddr = _laddr;
        if (_raddr != null) this._raddr = _raddr;
        if (_pfd != null) this._pfd = _pfd;
        if (_isConnected != null) this._isConnected = _isConnected;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fakeNetFD", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fakenetfddott_fakenetfd.__type__godot_internaldotnetdotNet_t_fakenetfddotT_fakeNetFD }) }, optional : false }, { name : "_family", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_sotype", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_net", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_laddr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr }, optional : false }, { name : "_raddr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr }, optional : false }, { name : "_pfd", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotpolldotpoll_fddotfd.__type__godot_internaldotinternaldotpolldotPoll_fddotFD }, optional : false }, { name : "_isConnected", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public var close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_close():() -> go.Error return @:check32 this._fakeNetFD.close;
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD.read;
    public var setDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this._fakeNetFD.setDeadline;
    public var setReadDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setReadDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this._fakeNetFD.setReadDeadline;
    public var setWriteDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setWriteDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this._fakeNetFD.setWriteDeadline;
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD.write;
    public var _accept(get, never) : () -> { var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__accept():() -> { var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } return @:check32 this._fakeNetFD._accept;
    public var _closeRead(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__closeRead():() -> go.Error return @:check32 this._fakeNetFD._closeRead;
    public var _closeWrite(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__closeWrite():() -> go.Error return @:check32 this._fakeNetFD._closeWrite;
    public var _connect(get, never) : (go._internal.context.Context_context.Context, go._internal.syscall.Syscall_sockaddr.Sockaddr, go._internal.syscall.Syscall_sockaddr.Sockaddr) -> { var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__connect():(go._internal.context.Context_context.Context, go._internal.syscall.Syscall_sockaddr.Sockaddr, go._internal.syscall.Syscall_sockaddr.Sockaddr) -> { var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } return @:check32 this._fakeNetFD._connect;
    public var _dup(get, never) : () -> { var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__dup():() -> { var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:check32 this._fakeNetFD._dup;
    public var _readFrom(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readFrom():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return @:check32 this._fakeNetFD._readFrom;
    public var _readFromInet4(get, never) : (go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readFromInet4():(go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD._readFromInet4;
    public var _readFromInet6(get, never) : (go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readFromInet6():(go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD._readFromInet6;
    public var _readMsg(get, never) : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readMsg():(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } return @:check32 this._fakeNetFD._readMsg;
    public var _readMsgInet4(get, never) : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.GoInt, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readMsgInet4():(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.GoInt, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:check32 this._fakeNetFD._readMsgInet4;
    public var _readMsgInet6(get, never) : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.GoInt, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readMsgInet6():(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.GoInt, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:check32 this._fakeNetFD._readMsgInet6;
    public var _writeMsg(get, never) : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go._internal.syscall.Syscall_sockaddr.Sockaddr) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeMsg():(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go._internal.syscall.Syscall_sockaddr.Sockaddr) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:check32 this._fakeNetFD._writeMsg;
    public var _writeMsgInet4(get, never) : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeMsgInet4():(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:check32 this._fakeNetFD._writeMsgInet4;
    public var _writeMsgInet6(get, never) : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeMsgInet6():(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:check32 this._fakeNetFD._writeMsgInet6;
    public var _writeTo(get, never) : (go.Slice<go.GoUInt8>, go._internal.syscall.Syscall_sockaddr.Sockaddr) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeTo():(go.Slice<go.GoUInt8>, go._internal.syscall.Syscall_sockaddr.Sockaddr) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD._writeTo;
    public var _writeToInet4(get, never) : (go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeToInet4():(go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD._writeToInet4;
    public var _writeToInet6(get, never) : (go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeToInet6():(go.Slice<go.GoUInt8>, go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._fakeNetFD._writeToInet6;
    public function __copy__() {
        return new T_netFD(_fakeNetFD, _family, _sotype, _net, _laddr, _raddr, _pfd, _isConnected);
    }
}
