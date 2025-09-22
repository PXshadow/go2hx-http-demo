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
function _parseNetwork(_ctx:go._internal.context.Context_context.Context, _network:go.GoString, _needsProto:Bool):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } {
        var _afnet = ("" : go.GoString), _proto = (0 : go.GoInt), _err = (null : go.Error);
        var _i = (go._internal.net.Net__last._last(_network?.__copy__(), (58 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L230"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L231"
            {
                final __value__ = _network;
                if (__value__ == (("tcp" : go.GoString)) || __value__ == (("tcp4" : go.GoString)) || __value__ == (("tcp6" : go.GoString))) {} else if (__value__ == (("udp" : go.GoString)) || __value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {} else if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L235"
                    if (_needsProto) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L236"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
                            _afnet = __tmp__._0;
                            _proto = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                } else if (__value__ == (("unix" : go.GoString)) || __value__ == (("unixgram" : go.GoString)) || __value__ == (("unixpacket" : go.GoString))) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L240"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
                        _afnet = __tmp__._0;
                        _proto = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L242"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _network?.__copy__(), _1 : (0 : go.GoInt), _2 : (null : go.Error) };
                _afnet = __tmp__._0;
                _proto = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        _afnet = (_network.__slice__(0, _i) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L245"
        {
            final __value__ = _afnet;
            if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {
                var _protostr = ((_network.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
                var __tmp__ = go._internal.net.Net__dtoi._dtoi(_protostr?.__copy__()), _proto:go.GoInt = __tmp__._0, _i:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L249"
                if ((!_ok || (_i != (_protostr.length)) : Bool)) {
                    {
                        var __tmp__ = go._internal.net.Net__lookupprotocol._lookupProtocol(_ctx, _protostr?.__copy__());
                        _proto = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L251"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L252"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : _err };
                            _afnet = __tmp__._0;
                            _proto = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L255"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _afnet?.__copy__(), _1 : _proto, _2 : (null : go.Error) };
                    _afnet = __tmp__._0;
                    _proto = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L257"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            _afnet = __tmp__._0;
            _proto = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
