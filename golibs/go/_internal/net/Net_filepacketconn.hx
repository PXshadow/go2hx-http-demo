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
function filePacketConn(_f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } {
        var _c = (null : go._internal.net.Net_packetconn.PacketConn), _err = (null : go.Error);
        {
            var __tmp__ = go._internal.net.Net__filepacketconn._filePacketConn(_f);
            _c = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/file.go#L47"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("file" : go.GoString), net : ("file+net" : go.GoString), source : (null : go._internal.net.Net_addr.Addr), addr : go.Go.asInterface((_f.name() : go._internal.net.Net_t_fileaddr.T_fileAddr), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fileaddrdott_fileaddr.__type__godot_internaldotnetdotNet_t_fileaddrdotT_fileAddr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/file.go#L50"
        return { _0 : _c, _1 : _err };
    }
