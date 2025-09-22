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
function _unixSocket(_ctx:go._internal.context.Context_context.Context, _net:go.GoString, _laddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _raddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _mode:go.GoString, _ctxCtrlFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error):{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } {
        var _sotype:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L18"
        {
            final __value__ = _net;
            if (__value__ == (("unix" : go.GoString))) {
                _sotype = (1 : go.GoInt);
            } else if (__value__ == (("unixgram" : go.GoString))) {
                _sotype = (2 : go.GoInt);
            } else if (__value__ == (("unixpacket" : go.GoString))) {
                _sotype = (4 : go.GoInt);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L26"
                return { _0 : null, _1 : go.Go.asInterface((_net : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L29"
        {
            final __value__ = _mode;
            if (__value__ == (("dial" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L31"
                if (((_laddr != null) && _laddr._isWildcard() : Bool)) {
                    _laddr = (null : go._internal.net.Net_t_sockaddr.T_sockaddr);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L34"
                if (((_raddr != null) && _raddr._isWildcard() : Bool)) {
                    _raddr = (null : go._internal.net.Net_t_sockaddr.T_sockaddr);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L37"
                if (((_raddr == null) && (((_sotype != (2 : go.GoInt)) || (_laddr == null) : Bool)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L38"
                    return { _0 : null, _1 : go._internal.net.Net__errmissingaddress._errMissingAddress };
                };
            } else if (__value__ == (("listen" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L42"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_((("unknown mode: " : go.GoString) + _mode?.__copy__() : go.GoString)?.__copy__()) };
            };
        };
        var __tmp__ = go._internal.net.Net__socket._socket(_ctx, _net?.__copy__(), (1 : go.GoInt), _sotype, (0 : go.GoInt), false, _laddr, _raddr, _ctxCtrlFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L46"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L47"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L49"
        return { _0 : _fd, _1 : (null : go.Error) };
    }
