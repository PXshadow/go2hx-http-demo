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
function _simpleMaskLength(_mask:go._internal.net.Net_ipmask.IPMask):go.GoInt {
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L380"
        if (_mask != null) for (_i => _v in _mask) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L381"
            if (_v == ((255 : go.GoUInt8))) {
                _n = (_n + ((8 : go.GoInt)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L383"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L387"
            while ((_v & (128 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L388"
                _n++;
                _v = (_v << ((1i64 : go.GoUInt64)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L392"
            if (_v != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L393"
                return (-1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L395"
            {
                _i++;
                while ((_i < (_mask.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L396"
                    if (_mask[(_i : go.GoInt)] != ((0 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L397"
                        return (-1 : go.GoInt);
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L400"
            break;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L402"
        return _n;
    }
