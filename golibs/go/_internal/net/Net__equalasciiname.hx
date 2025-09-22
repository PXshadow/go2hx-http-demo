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
function _equalASCIIName(_x:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name, _y:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L53"
        if (_x.length_ != (_y.length_)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L54"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L56"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_x.length_ : go.GoInt) : Bool)) {
                var _a = (_x.data[(_i : go.GoInt)] : go.GoUInt8);
var _b = (_y.data[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L59"
                if ((((65 : go.GoUInt8) <= _a : Bool) && (_a <= (90 : go.GoUInt8) : Bool) : Bool)) {
                    _a = (_a + ((32 : go.GoUInt8)) : go.GoUInt8);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L62"
                if ((((65 : go.GoUInt8) <= _b : Bool) && (_b <= (90 : go.GoUInt8) : Bool) : Bool)) {
                    _b = (_b + ((32 : go.GoUInt8)) : go.GoUInt8);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L65"
                if (_a != (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L66"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L69"
        return true;
    }
