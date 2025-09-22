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
function parseMAC(_s:go.GoString):{ var _0 : go._internal.net.Net_hardwareaddr.HardwareAddr; var _1 : go.Error; } {
        var _hw = (new go._internal.net.Net_hardwareaddr.HardwareAddr(0, 0) : go._internal.net.Net_hardwareaddr.HardwareAddr), _err = (null : go.Error);
        var _i_206:go.GoInt = (0 : go.GoInt);
        var _x_205:go.GoInt = (0 : go.GoInt);
        var _n_204:go.GoInt = (0 : go.GoInt);
        var _ok_203:Bool = false;
        var _i_202:go.GoInt = (0 : go.GoInt);
        var _x_201:go.GoInt = (0 : go.GoInt);
        var _n_200:go.GoInt = (0 : go.GoInt);
        var _ok_207:Bool = false;
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L40"
                    if (((_s.length) < (14 : go.GoInt) : Bool)) {
                        _gotoNext = 4398351i64;
                    } else {
                        _gotoNext = 4398371i64;
                    };
                } else if (__value__ == (4398351i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398371i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L44"
                    if (((_s[(2 : go.GoInt)] == (58 : go.GoUInt8)) || (_s[(2 : go.GoInt)] == (45 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4398401i64;
                    } else if (_s[(4 : go.GoInt)] == ((46 : go.GoUInt8))) {
                        _gotoNext = 4398701i64;
                    } else {
                        _gotoNext = 4399061i64;
                    };
                } else if (__value__ == (4398401i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L45"
                    if (((((_s.length) + (1 : go.GoInt) : go.GoInt)) % (3 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                        _gotoNext = 4398426i64;
                    } else {
                        _gotoNext = 4398448i64;
                    };
                } else if (__value__ == (4398426i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398448i64)) {
                    _n_200 = ((((_s.length) + (1 : go.GoInt) : go.GoInt)) / (3 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L49"
                    if (((_n_200 != ((6 : go.GoInt)) && _n_200 != ((8 : go.GoInt)) : Bool) && (_n_200 != (20 : go.GoInt)) : Bool)) {
                        _gotoNext = 4398503i64;
                    } else {
                        _gotoNext = 4398525i64;
                    };
                } else if (__value__ == (4398503i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398525i64)) {
                    _hw = (new go.Slice<go.GoUInt8>((_n_200 : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_hardwareaddr.HardwareAddr);
                    _gotoNext = 4398553i64;
                } else if (__value__ == (4398553i64)) {
                    {
                        final __tmp__0 = (0 : go.GoInt);
                        final __tmp__1 = (0 : go.GoInt);
                        _x_201 = @:binopAssign __tmp__0;
                        _i_202 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 4398554i64;
                } else if (__value__ == (4398554i64)) {
                    //"file:///#L0"
                    if ((_i_202 < _n_200 : Bool)) {
                        _gotoNext = 4398583i64;
                    } else {
                        _gotoNext = 4399080i64;
                    };
                } else if (__value__ == (4398583i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L55"
                    {
                        {
                            var __tmp__ = go._internal.net.Net__xtoi2._xtoi2((_s.__slice__(_x_201) : go.GoString)?.__copy__(), _s[(2 : go.GoInt)]);
                            _hw[(_i_202 : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _ok_203 = @:tmpset0 __tmp__._1;
                        };
                        if (!_ok_203) {
                            _gotoNext = 4398642i64;
                        } else {
                            _gotoNext = 4398667i64;
                        };
                    };
                } else if (__value__ == (4398642i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398667i64)) {
                    _x_201 = (_x_201 + ((3 : go.GoInt)) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L53"
                    _i_202++;
                    _gotoNext = 4398554i64;
                } else if (__value__ == (4398701i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L61"
                    if (((((_s.length) + (1 : go.GoInt) : go.GoInt)) % (5 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                        _gotoNext = 4398726i64;
                    } else {
                        _gotoNext = 4398748i64;
                    };
                } else if (__value__ == (4398726i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398748i64)) {
                    _n_204 = (((2 : go.GoInt) * (((_s.length) + (1 : go.GoInt) : go.GoInt)) : go.GoInt) / (5 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L65"
                    if (((_n_204 != ((6 : go.GoInt)) && _n_204 != ((8 : go.GoInt)) : Bool) && (_n_204 != (20 : go.GoInt)) : Bool)) {
                        _gotoNext = 4398807i64;
                    } else {
                        _gotoNext = 4398829i64;
                    };
                } else if (__value__ == (4398807i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398829i64)) {
                    _hw = (new go.Slice<go.GoUInt8>((_n_204 : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.net.Net_hardwareaddr.HardwareAddr);
                    _gotoNext = 4398857i64;
                } else if (__value__ == (4398857i64)) {
                    {
                        final __tmp__0 = (0 : go.GoInt);
                        final __tmp__1 = (0 : go.GoInt);
                        _x_205 = @:binopAssign __tmp__0;
                        _i_206 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 4398858i64;
                } else if (__value__ == (4398858i64)) {
                    //"file:///#L0"
                    if ((_i_206 < _n_204 : Bool)) {
                        _gotoNext = 4398890i64;
                    } else {
                        _gotoNext = 4399080i64;
                    };
                } else if (__value__ == (4398890i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L71"
                    {
                        {
                            var __tmp__ = go._internal.net.Net__xtoi2._xtoi2((_s.__slice__(_x_205, (_x_205 + (2 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), (0 : go.GoUInt8));
                            _hw[(_i_206 : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _ok_207 = @:tmpset0 __tmp__._1;
                        };
                        if (!_ok_207) {
                            _gotoNext = 4398949i64;
                        } else {
                            _gotoNext = 4398974i64;
                        };
                    };
                } else if (__value__ == (4398949i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4398974i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L74"
                    {
                        {
                            var __tmp__ = go._internal.net.Net__xtoi2._xtoi2((_s.__slice__((_x_205 + (2 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), _s[(4 : go.GoInt)]);
                            _hw[(_i_206 + (1 : go.GoInt) : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _ok_207 = @:tmpset0 __tmp__._1;
                        };
                        if (!_ok_207) {
                            _gotoNext = 4399017i64;
                        } else {
                            _gotoNext = 4399042i64;
                        };
                    };
                } else if (__value__ == (4399017i64)) {
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4399042i64)) {
                    _x_205 = (_x_205 + ((5 : go.GoInt)) : go.GoInt);
                    _i_206 = (_i_206 + ((2 : go.GoInt)) : go.GoInt);
                    _gotoNext = 4398858i64;
                } else if (__value__ == (4399061i64)) {
                    _gotoNext = 4399061i64;
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4399080i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L82"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_hardwareaddr.HardwareAddr; var _1 : go.Error; } = { _0 : _hw, _1 : (null : go.Error) };
                        _hw = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 4399096i64;
                } else if (__value__ == (4399096i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/mac.go#L85"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_hardwareaddr.HardwareAddr; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid MAC address" : go.GoString), addr : _s?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
                        _hw = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
