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
function _stringsHasSuffixFold(_s:go.GoString, _suffix:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L299"
        return (((_s.length) >= (_suffix.length) : Bool) && go._internal.net.Net__stringsequalfold._stringsEqualFold((_s.__slice__(((_s.length) - (_suffix.length) : go.GoInt)) : go.GoString)?.__copy__(), _suffix?.__copy__()) : Bool);
    }
