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
@:keep @:allow(go._internal.net.Net.T_addrList_asInterface) class T_addrList_static_extension {
    @:keep
    @:tdfield
    static public function _partition( _addrs:go._internal.net.Net_t_addrlist.T_addrList, _strategy:go._internal.net.Net_addr.Addr -> Bool):{ var _0 : go._internal.net.Net_t_addrlist.T_addrList; var _1 : go._internal.net.Net_t_addrlist.T_addrList; } {
        @:recv var _addrs:go._internal.net.Net_t_addrlist.T_addrList = _addrs;
        var _primaries = (new go._internal.net.Net_t_addrlist.T_addrList(0, 0) : go._internal.net.Net_t_addrlist.T_addrList), _fallbacks = (new go._internal.net.Net_t_addrlist.T_addrList(0, 0) : go._internal.net.Net_t_addrlist.T_addrList);
        var _primaryLabel:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L116"
        if (_addrs != null) for (_i => _addr in _addrs) {
            var _label = (_strategy(_addr) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L118"
            if (((_i == (0 : go.GoInt)) || (_label == _primaryLabel) : Bool)) {
                _primaryLabel = _label;
                _primaries = (_primaries.__append__(_addr) : go._internal.net.Net_t_addrlist.T_addrList);
            } else {
                _fallbacks = (_fallbacks.__append__(_addr) : go._internal.net.Net_t_addrlist.T_addrList);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L125"
        return { _0 : _primaries, _1 : _fallbacks };
    }
    @:keep
    @:tdfield
    static public function _first( _addrs:go._internal.net.Net_t_addrlist.T_addrList, _strategy:go._internal.net.Net_addr.Addr -> Bool):go._internal.net.Net_addr.Addr {
        @:recv var _addrs:go._internal.net.Net_t_addrlist.T_addrList = _addrs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L100"
        if (_addrs != null) for (__3 => _addr in _addrs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L101"
            if (_strategy(_addr)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L102"
                return _addr;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L105"
        return _addrs[(0 : go.GoInt)];
    }
    @:keep
    @:tdfield
    static public function _forResolve( _addrs:go._internal.net.Net_t_addrlist.T_addrList, _network:go.GoString, _addr:go.GoString):go._internal.net.Net_addr.Addr {
        @:recv var _addrs:go._internal.net.Net_t_addrlist.T_addrList = _addrs;
        var _want6:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L83"
        {
            final __value__ = _network;
            if (__value__ == (("ip" : go.GoString))) {
                _want6 = (go._internal.net.Net__count._count(_addr?.__copy__(), (58 : go.GoUInt8)) > (0 : go.GoInt) : Bool);
            } else if (__value__ == (("tcp" : go.GoString)) || __value__ == (("udp" : go.GoString))) {
                _want6 = (go._internal.net.Net__count._count(_addr?.__copy__(), (91 : go.GoUInt8)) > (0 : go.GoInt) : Bool);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L91"
        if (_want6) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L92"
            return _addrs._first(go._internal.net.Net__isnotipv4._isNotIPv4);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L94"
        return _addrs._first(go._internal.net.Net__isipv4._isIPv4);
    }
}
