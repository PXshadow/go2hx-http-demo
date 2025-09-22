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
function pipe():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go._internal.net.Net_conn.Conn; } {
        var _cb1 = (new go.Chan<go.Slice<go.GoUInt8>>(0, () -> (null : go.Slice<go.GoUInt8>)) : go.Chan<go.Slice<go.GoUInt8>>);
        var _cb2 = (new go.Chan<go.Slice<go.GoUInt8>>(0, () -> (null : go.Slice<go.GoUInt8>)) : go.Chan<go.Slice<go.GoUInt8>>);
        var _cn1 = (new go.Chan<go.GoInt>(0, () -> (0 : go.GoInt)) : go.Chan<go.GoInt>);
        var _cn2 = (new go.Chan<go.GoInt>(0, () -> (0 : go.GoInt)) : go.Chan<go.GoInt>);
        var _done1 = (new go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>(0, () -> ({  } : go._internal.net.Net_t__struct_21.T__struct_21)) : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
        var _done2 = (new go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>(0, () -> ({  } : go._internal.net.Net_t__struct_21.T__struct_21)) : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
        var _p1 = (go.Go.setRef(({ _rdRx : _cb1, _rdTx : _cn1, _wrTx : _cb2, _wrRx : _cn2, _localDone : _done1, _remoteDone : _done2, _readDeadline : go._internal.net.Net__makepipedeadline._makePipeDeadline()?.__copy__(), _writeDeadline : go._internal.net.Net__makepipedeadline._makePipeDeadline()?.__copy__() } : go._internal.net.Net_t_pipe.T_pipe), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipedott_pipe.__type__godot_internaldotnetdotNet_t_pipedotT_pipe })) : go.Ref<go._internal.net.Net_t_pipe.T_pipe>);
        var _p2 = (go.Go.setRef(({ _rdRx : _cb2, _rdTx : _cn2, _wrTx : _cb1, _wrRx : _cn1, _localDone : _done2, _remoteDone : _done1, _readDeadline : go._internal.net.Net__makepipedeadline._makePipeDeadline()?.__copy__(), _writeDeadline : go._internal.net.Net__makepipedeadline._makePipeDeadline()?.__copy__() } : go._internal.net.Net_t_pipe.T_pipe), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipedott_pipe.__type__godot_internaldotnetdotNet_t_pipedotT_pipe })) : go.Ref<go._internal.net.Net_t_pipe.T_pipe>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L135"
        return { _0 : go.Go.asInterface(_p1, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipedott_pipe.__type__godot_internaldotnetdotNet_t_pipedotT_pipe })), _1 : go.Go.asInterface(_p2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipedott_pipe.__type__godot_internaldotnetdotNet_t_pipedotT_pipe })) };
    }
