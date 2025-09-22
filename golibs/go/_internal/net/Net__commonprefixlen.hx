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
function _commonPrefixLen(_a:go._internal.net.netip.Netip_addr.Addr, _b:go._internal.net.Net_ip.IP):go.GoInt {
        var _cpl = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L344"
        {
            var _b4 = (_b.to4() : go._internal.net.Net_ip.IP);
            if (_b4 != null) {
                _b = _b4;
            };
        };
        var _aAsSlice = _a.asSlice();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L348"
        if ((_aAsSlice.length) != ((_b.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L349"
            return _cpl = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L352"
        if (((_aAsSlice.length) > (8 : go.GoInt) : Bool)) {
            _aAsSlice = (_aAsSlice.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _b = (_b.__slice__(0, (8 : go.GoInt)) : go._internal.net.Net_ip.IP);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L356"
        while (((_aAsSlice.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L357"
            if (_aAsSlice[(0 : go.GoInt)] == (_b[((0 : go.GoInt) : go.GoInt)])) {
                _cpl = (_cpl + ((8 : go.GoInt)) : go.GoInt);
                _aAsSlice = (_aAsSlice.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
                _b = (_b.__slice__((1 : go.GoInt)) : go._internal.net.Net_ip.IP);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L361"
                continue;
            };
            var _bits = (8 : go.GoInt);
            var __tv0 = (_aAsSlice[(0 : go.GoInt)] : go.GoUInt8), __tv1 = (_b[(0 : go.GoInt)] : go.GoUInt8);
var _bb = __tv1, _ab = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L365"
            while (true) {
                _ab = (_ab >> ((1i64 : go.GoUInt64)) : go.GoUInt8);
                _bb = (_bb >> ((1i64 : go.GoUInt64)) : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L368"
                _bits--;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L369"
                if (_ab == (_bb)) {
                    _cpl = (_cpl + (_bits) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L371"
                    return _cpl;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L375"
        return _cpl;
    }
