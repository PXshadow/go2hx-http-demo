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
function cIDRMask(_ones:go.GoInt, _bits:go.GoInt):go._internal.net.Net_ipmask.IPMask {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L79"
        if (((_bits != (32 : go.GoInt)) && (_bits != (128 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L80"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L82"
        if (((_ones < (0 : go.GoInt) : Bool) || (_ones > _bits : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L83"
            return null;
        };
        var _l = (_bits / (8 : go.GoInt) : go.GoInt);
        var _m = (new go.Slice<go.GoUInt8>((_l : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_ipmask.IPMask);
        var _n = (_ones : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L88"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _l : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L89"
                if ((_n >= (8u32 : go.GoUInt) : Bool)) {
                    _m[(_i : go.GoInt)] = (255 : go.GoUInt8);
                    _n = (_n - ((8u32 : go.GoUInt)) : go.GoUInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L92"
                    {
                        _i++;
                        continue;
                    };
                };
_m[(_i : go.GoInt)] = (-1 ^ (((255 : go.GoUInt8) >> _n : go.GoUInt8) : go.GoUInt8));
_n = (0u32 : go.GoUInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L97"
        return _m;
    }
