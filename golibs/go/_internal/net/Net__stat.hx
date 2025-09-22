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
function _stat(_name:go.GoString):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } {
        var _mtime = ({} : go._internal.time.Time_time.Time), _size = (0 : go.GoInt64), _err = (null : go.Error);
        var __tmp__ = go._internal.os.Os_stat.stat(_name?.__copy__()), _st:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L85"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L86"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } = { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : (0i64 : go.GoInt64), _2 : _err };
                _mtime = __tmp__._0;
                _size = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L88"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } = { _0 : _st.modTime()?.__copy__(), _1 : _st.size(), _2 : (null : go.Error) };
            _mtime = __tmp__._0;
            _size = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
