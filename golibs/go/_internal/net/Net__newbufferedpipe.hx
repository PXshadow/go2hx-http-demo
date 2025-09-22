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
function _newBufferedPipe(_softLimit:go.GoInt):go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> {
        var _p = (go.Go.setRef(({ _softLimit : _softLimit } : go._internal.net.Net_t_bufferedpipe.T_bufferedPipe), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_bufferedpipedott_bufferedpipe.__type__godot_internaldotnetdotNet_t_bufferedpipedotT_bufferedPipe })) : go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>);
        (@:checkr _p ?? throw "null pointer dereference")._rCond.l = go.Go.asInterface((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }));
        (@:checkr _p ?? throw "null pointer dereference")._wCond.l = go.Go.asInterface((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L256"
        return _p;
    }
