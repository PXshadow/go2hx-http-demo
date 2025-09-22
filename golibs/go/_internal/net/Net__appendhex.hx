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
function _appendHex(_dst:go.Slice<go.GoUInt8>, _i:go.GoUInt32):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L185"
        if (_i == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L186"
            return (_dst.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L188"
        {
            var _j = (7 : go.GoInt);
            while ((_j >= (0 : go.GoInt) : Bool)) {
                var _v = (_i >> ((_j * (4 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L190"
                if ((_v > (0u32 : go.GoUInt32) : Bool)) {
                    _dst = (_dst.__append__(("0123456789abcdef" : go.GoString)[((_v & (15u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                };
                _j--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L194"
        return _dst;
    }
