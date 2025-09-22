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
function _filePacketConn(_f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/file_stub.go#L16"
        return { _0 : (null : go._internal.net.Net_packetconn.PacketConn), _1 : go.Go.asInterface((new go.GoUIntptr(92) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
    }
