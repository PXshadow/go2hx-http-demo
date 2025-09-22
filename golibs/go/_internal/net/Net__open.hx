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
function _open(_name:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_t_file.T_file>; var _1 : go.Error; } {
        var __tmp__ = go._internal.os.Os_open.open(_name?.__copy__()), _fd:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L77"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L78"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L80"
        return { _0 : (go.Go.setRef((new go._internal.net.Net_t_file.T_file(_fd, (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (65536 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>), false) : go._internal.net.Net_t_file.T_file), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_filedott_file.__type__godot_internaldotnetdotNet_t_filedotT_file })) : go.Ref<go._internal.net.Net_t_file.T_file>), _1 : (null : go.Error) };
    }
