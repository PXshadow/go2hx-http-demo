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
function _favoriteAddrFamily(_network:go.GoString, _laddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _raddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _mode:go.GoString):{ var _0 : go.GoInt; var _1 : Bool; } {
        var _family = (0 : go.GoInt), _ipv6only = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L113"
        {
            final __value__ = _network[((_network.length) - (1 : go.GoInt) : go.GoInt)];
            if (__value__ == ((52 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L115"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (2 : go.GoInt), _1 : false };
                    _family = __tmp__._0;
                    _ipv6only = __tmp__._1;
                    __tmp__;
                };
            } else if (__value__ == ((54 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L117"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (3 : go.GoInt), _1 : true };
                    _family = __tmp__._0;
                    _ipv6only = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L120"
        if (((_mode == ("listen" : go.GoString)) && (((_laddr == null) || _laddr._isWildcard() : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L121"
            if ((go._internal.net.Net__supportsipv4map._supportsIPv4map() || !go._internal.net.Net__supportsipv4._supportsIPv4() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L122"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (3 : go.GoInt), _1 : false };
                    _family = __tmp__._0;
                    _ipv6only = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L124"
            if (_laddr == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L125"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (2 : go.GoInt), _1 : false };
                    _family = __tmp__._0;
                    _ipv6only = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L127"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _laddr._family(), _1 : false };
                _family = __tmp__._0;
                _ipv6only = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L130"
        if (((((_laddr == null) || (_laddr._family() == (2 : go.GoInt)) : Bool)) && (((_raddr == null) || (_raddr._family() == (2 : go.GoInt)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L132"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (2 : go.GoInt), _1 : false };
                _family = __tmp__._0;
                _ipv6only = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L134"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (3 : go.GoInt), _1 : false };
            _family = __tmp__._0;
            _ipv6only = __tmp__._1;
            __tmp__;
        };
    }
