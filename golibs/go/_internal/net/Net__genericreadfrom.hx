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
function _genericReadFrom(_w:go._internal.io.Io_writer.Writer, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L671"
        return go._internal.io.Io_copy.copy(go.Go.asInterface((new go._internal.net.Net_t_writeronly.T_writerOnly(_w) : go._internal.net.Net_t_writeronly.T_writerOnly), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_writeronlydott_writeronly.__type__godot_internaldotnetdotNet_t_writeronlydotT_writerOnly), _r);
    }
