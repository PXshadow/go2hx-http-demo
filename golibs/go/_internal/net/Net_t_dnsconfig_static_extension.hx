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
@:keep @:allow(go._internal.net.Net.T_dnsConfig_asInterface) class T_dnsConfig_static_extension {
    @:keep
    @:tdfield
    static public function _serverOffset( _c:go.Ref<go._internal.net.Net_t_dnsconfig.T_dnsConfig>):go.GoUInt32 {
        @:recv var _c:go.Ref<go._internal.net.Net_t_dnsconfig.T_dnsConfig> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsconfig.go#L41"
        if ((@:checkr _c ?? throw "null pointer dereference")._rotate) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsconfig.go#L42"
            return (go._internal.sync.atomic_.Atomic__adduint32.addUint32(go.Go.pointer((@:checkr _c ?? throw "null pointer dereference")._soffset), (1u32 : go.GoUInt32)) - (1u32 : go.GoUInt32) : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsconfig.go#L44"
        return (0u32 : go.GoUInt32);
    }
}
