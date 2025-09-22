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
function _xtoi(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } {
        var _n = (0 : go.GoInt), _i = (0 : go.GoInt), _ok = false;
        _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L148"
        {
            _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L149"
                if ((((48 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool)) {
                    _n = (_n * ((16 : go.GoInt)) : go.GoInt);
                    _n = (_n + (((_s[(_i : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt)) : go.GoInt);
                } else if ((((97 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (102 : go.GoUInt8) : Bool) : Bool)) {
                    _n = (_n * ((16 : go.GoInt)) : go.GoInt);
                    _n = (_n + ((((_s[(_i : go.GoInt)] - (97 : go.GoUInt8) : go.GoUInt8) : go.GoInt) + (10 : go.GoInt) : go.GoInt)) : go.GoInt);
                } else if ((((65 : go.GoUInt8) <= _s[(_i : go.GoInt)] : Bool) && (_s[(_i : go.GoInt)] <= (70 : go.GoUInt8) : Bool) : Bool)) {
                    _n = (_n * ((16 : go.GoInt)) : go.GoInt);
                    _n = (_n + ((((_s[(_i : go.GoInt)] - (65 : go.GoUInt8) : go.GoUInt8) : go.GoInt) + (10 : go.GoInt) : go.GoInt)) : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L159"
                    break;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L161"
                if ((_n >= (16777215 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L162"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : _i, _2 : false };
                        _n = __tmp__._0;
                        _i = __tmp__._1;
                        _ok = __tmp__._2;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L165"
        if (_i == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L166"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : _i, _2 : false };
                _n = __tmp__._0;
                _i = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L168"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : _n, _1 : _i, _2 : true };
            _n = __tmp__._0;
            _i = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }
