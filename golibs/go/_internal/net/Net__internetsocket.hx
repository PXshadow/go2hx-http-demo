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
function _internetSocket(_ctx:go._internal.context.Context_context.Context, _net:go.GoString, _laddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _raddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _sotype:go.GoInt, _proto:go.GoInt, _mode:go.GoString, _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error):{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } {
        var _fd = (null : go.Ref<go._internal.net.Net_t_netfd.T_netFD>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L138"
        if (((false && _mode == (("dial" : go.GoString)) : Bool) && _raddr._isWildcard() : Bool)) {
            _raddr = _raddr._toLocal(_net?.__copy__());
        };
        var __tmp__ = go._internal.net.Net__favoriteaddrfamily._favoriteAddrFamily(_net?.__copy__(), _laddr, _raddr, _mode?.__copy__()), _family:go.GoInt = __tmp__._0, _ipv6only:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock_posix.go#L142"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__socket._socket(_ctx, _net?.__copy__(), _family, _sotype, _proto, _ipv6only, _laddr, _raddr, _ctrlCtxFn);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
