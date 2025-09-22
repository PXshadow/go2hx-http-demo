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
@:keep @:allow(go._internal.net.Net.HardwareAddr_asInterface) class HardwareAddr_static_extension {
    @:keep
    @:tdfield
    static public function string( _a:go._internal.net.Net_hardwareaddr.HardwareAddr):go.GoString {
        @:recv var _a:go._internal.net.Net_hardwareaddr.HardwareAddr = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L13"
        if ((_a.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L14"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (((_a.length) * (3 : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L17"
        if (_a != null) for (_i => _b in _a) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L18"
            if ((_i > (0 : go.GoInt) : Bool)) {
                _buf = (_buf.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
            _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_b >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_b & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L24"
        return (_buf : go.GoString)?.__copy__();
    }
}
