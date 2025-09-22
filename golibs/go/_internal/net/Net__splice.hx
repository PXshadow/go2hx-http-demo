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
function _splice(_c:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; var _2 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/splice_stub.go#L12"
        return { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error), _2 : false };
    }
