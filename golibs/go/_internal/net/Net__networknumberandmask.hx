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
function _networkNumberAndMask(_n:go.Ref<go._internal.net.Net_ipnet.IPNet>):{ var _0 : go._internal.net.Net_ip.IP; var _1 : go._internal.net.Net_ipmask.IPMask; } {
        var _ip = (new go._internal.net.Net_ip.IP(0, 0) : go._internal.net.Net_ip.IP), _m = (new go._internal.net.Net_ipmask.IPMask(0, 0) : go._internal.net.Net_ipmask.IPMask);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L425"
        {
            _ip = (@:checkr _n ?? throw "null pointer dereference").iP.to4();
            if (_ip == null) {
                _ip = (@:checkr _n ?? throw "null pointer dereference").iP;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L427"
                if ((_ip.length) != ((16 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L428"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_ip.IP; var _1 : go._internal.net.Net_ipmask.IPMask; } = { _0 : null, _1 : null };
                        _ip = __tmp__._0;
                        _m = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        _m = (@:checkr _n ?? throw "null pointer dereference").mask;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L432"
        {
            final __value__ = (_m.length);
            if (__value__ == ((4 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L434"
                if ((_ip.length) != ((4 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L435"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_ip.IP; var _1 : go._internal.net.Net_ipmask.IPMask; } = { _0 : null, _1 : null };
                        _ip = __tmp__._0;
                        _m = __tmp__._1;
                        __tmp__;
                    };
                };
            } else if (__value__ == ((16 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L438"
                if ((_ip.length) == ((4 : go.GoInt))) {
                    _m = (_m.__slice__((12 : go.GoInt)) : go._internal.net.Net_ipmask.IPMask);
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L442"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_ip.IP; var _1 : go._internal.net.Net_ipmask.IPMask; } = { _0 : null, _1 : null };
                    _ip = __tmp__._0;
                    _m = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L444"
        return { _0 : _ip, _1 : _m };
    }
