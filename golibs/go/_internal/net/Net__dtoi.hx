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
function _dtoi(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } {
        var _n = (0 : go.GoInt), _i = (0 : go.GoInt), _ok = false;
        _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L132"
        {
            _i = (0 : go.GoInt);
            while ((((_i < (_s.length) : Bool) && ((48 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool)) {
                _n = ((_n * (10 : go.GoInt) : go.GoInt) + ((_s[(_i : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L134"
                if ((_n >= (16777215 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L135"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (16777215 : go.GoInt), _1 : _i, _2 : false };
                        _n = __tmp__._0;
                        _i = __tmp__._1;
                        _ok = __tmp__._2;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L138"
        if (_i == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L139"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : false };
                _n = __tmp__._0;
                _i = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L141"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : _n, _1 : _i, _2 : true };
            _n = __tmp__._0;
            _i = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }
