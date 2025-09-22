package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function equalFold(_s:go.Slice<go.GoUInt8>, _t:go.Slice<go.GoUInt8>):Bool {
        var _r_38:go.GoInt32 = (0 : go.GoInt32);
        var _tr_35:go.GoInt32 = (0 : go.GoInt32);
        var _sr_32:go.GoUInt8 = (0 : go.GoUInt8);
        var _r_40:go.GoInt32 = (0 : go.GoInt32);
        var _sr_34:go.GoInt32 = (0 : go.GoInt32);
        var _tr_33:go.GoUInt8 = (0 : go.GoUInt8);
        var _i_31:go.GoInt = (0 : go.GoInt);
        var _size_39:go.GoInt = (0 : go.GoInt);
        var _size_37:go.GoInt = (0 : go.GoInt);
        var _r_36:go.GoInt32 = (0 : go.GoInt32);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _i_31 = (0 : go.GoInt);
                    0i64;
                    _gotoNext = 2943487i64;
                } else if (__value__ == (2943487i64)) {
                    //"file:///#L0"
                    if (((_i_31 < (_s.length) : Bool) && (_i_31 < (_t.length) : Bool) : Bool)) {
                        _gotoNext = 2943523i64;
                    } else {
                        _gotoNext = 2943912i64;
                    };
                } else if (__value__ == (2943523i64)) {
                    _sr_32 = _s[(_i_31 : go.GoInt)];
                    _tr_33 = _t[(_i_31 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1184"
                    if (((_sr_32 | _tr_33 : go.GoUInt8) >= (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 2943579i64;
                    } else {
                        _gotoNext = 2943623i64;
                    };
                } else if (__value__ == (2943579i64)) {
                    _gotoNext = 2943937i64;
                } else if (__value__ == (2943623i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1189"
                    if (_tr_33 == (_sr_32)) {
                        _gotoNext = 2943635i64;
                    } else {
                        _gotoNext = 2943700i64;
                    };
                } else if (__value__ == (2943635i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1181"
                    _i_31++;
                    _gotoNext = 2943487i64;
                } else if (__value__ == (2943700i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1194"
                    if ((_tr_33 < _sr_32 : Bool)) {
                        _gotoNext = 2943711i64;
                    } else {
                        _gotoNext = 2943786i64;
                    };
                } else if (__value__ == (2943711i64)) {
                    {
                        final __tmp__0 = _sr_32;
                        final __tmp__1 = _tr_33;
                        _tr_33 = @:binopAssign __tmp__0;
                        _sr_32 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2943786i64;
                } else if (__value__ == (2943786i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1198"
                    if (((((65 : go.GoUInt8) <= _sr_32 : Bool) && (_sr_32 <= (90 : go.GoUInt8) : Bool) : Bool) && (_tr_33 == ((_sr_32 + (97 : go.GoUInt8) : go.GoUInt8) - (65 : go.GoUInt8) : go.GoUInt8)) : Bool)) {
                        _gotoNext = 2943832i64;
                    } else {
                        _gotoNext = 2943852i64;
                    };
                } else if (__value__ == (2943832i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1181"
                    _i_31++;
                    _gotoNext = 2943487i64;
                } else if (__value__ == (2943852i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1201"
                    return false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1181"
                    _i_31++;
                    _gotoNext = 2943487i64;
                } else if (__value__ == (2943912i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1204"
                    return (_s.length) == ((_t.length));
                    _gotoNext = 2943937i64;
                } else if (__value__ == (2943937i64)) {
                    _s = (_s.__slice__(_i_31) : go.Slice<go.GoUInt8>);
                    _t = (_t.__slice__(_i_31) : go.Slice<go.GoUInt8>);
                    0i64;
                    _gotoNext = 2943972i64;
                } else if (__value__ == (2943972i64)) {
                    //"file:///#L0"
                    if (((_s.length != (0 : go.GoInt)) && (_t.length != (0 : go.GoInt)) : Bool)) {
                        _gotoNext = 2944003i64;
                    } else {
                        _gotoNext = 2944978i64;
                    };
                } else if (__value__ == (2944003i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1212"
                    if ((_s[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 2944084i64;
                    } else {
                        _gotoNext = 2944124i64;
                    };
                } else if (__value__ == (2944084i64)) {
                    {
                        final __tmp__0 = (_s[(0 : go.GoInt)] : go.GoInt32);
                        final __tmp__1 = (_s.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
                        _sr_34 = @:binopAssign __tmp__0;
                        _s = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2944188i64;
                } else if (__value__ == (2944124i64)) {
                    _gotoNext = 2944124i64;
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_s);
                        _r_36 = @:tmpset0 __tmp__._0;
                        _size_37 = @:tmpset0 __tmp__._1;
                    };
                    {
                        final __tmp__0 = _r_36;
                        final __tmp__1 = (_s.__slice__(_size_37) : go.Slice<go.GoUInt8>);
                        _sr_34 = @:binopAssign __tmp__0;
                        _s = @:binopAssign __tmp__1;
                    };
                    0i64;
                    _gotoNext = 2944188i64;
                } else if (__value__ == (2944188i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1218"
                    if ((_t[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 2944212i64;
                    } else {
                        _gotoNext = 2944252i64;
                    };
                } else if (__value__ == (2944212i64)) {
                    {
                        final __tmp__0 = (_t[(0 : go.GoInt)] : go.GoInt32);
                        final __tmp__1 = (_t.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
                        _tr_35 = @:binopAssign __tmp__0;
                        _t = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2944388i64;
                } else if (__value__ == (2944252i64)) {
                    _gotoNext = 2944252i64;
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_t);
                        _r_38 = @:tmpset0 __tmp__._0;
                        _size_39 = @:tmpset0 __tmp__._1;
                    };
                    {
                        final __tmp__0 = _r_38;
                        final __tmp__1 = (_t.__slice__(_size_39) : go.Slice<go.GoUInt8>);
                        _tr_35 = @:binopAssign __tmp__0;
                        _t = @:binopAssign __tmp__1;
                    };
                    0i64;
                    _gotoNext = 2944388i64;
                } else if (__value__ == (2944388i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1228"
                    if (_tr_35 == (_sr_34)) {
                        _gotoNext = 2944400i64;
                    } else {
                        _gotoNext = 2944465i64;
                    };
                } else if (__value__ == (2944400i64)) {
                    0i64;
                    _gotoNext = 2943972i64;
                } else if (__value__ == (2944465i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1233"
                    if ((_tr_35 < _sr_34 : Bool)) {
                        _gotoNext = 2944476i64;
                    } else {
                        _gotoNext = 2944530i64;
                    };
                } else if (__value__ == (2944476i64)) {
                    {
                        final __tmp__0 = _sr_34;
                        final __tmp__1 = _tr_35;
                        _tr_35 = @:binopAssign __tmp__0;
                        _sr_34 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2944530i64;
                } else if (__value__ == (2944530i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1237"
                    if ((_tr_35 < (128 : go.GoInt32) : Bool)) {
                        _gotoNext = 2944552i64;
                    } else {
                        _gotoNext = 2944805i64;
                    };
                } else if (__value__ == (2944552i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1239"
                    if (((((65 : go.GoInt32) <= _sr_34 : Bool) && (_sr_34 <= (90 : go.GoInt32) : Bool) : Bool) && (_tr_35 == ((_sr_34 + (97 : go.GoInt32) : go.GoInt32) - (65 : go.GoInt32) : go.GoInt32)) : Bool)) {
                        _gotoNext = 2944652i64;
                    } else {
                        _gotoNext = 2944675i64;
                    };
                } else if (__value__ == (2944652i64)) {
                    0i64;
                    _gotoNext = 2943972i64;
                } else if (__value__ == (2944675i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1242"
                    return false;
                    _gotoNext = 2944805i64;
                } else if (__value__ == (2944805i64)) {
                    _r_40 = go._internal.unicode.Unicode_simplefold.simpleFold(_sr_34);
                    0i64;
                    _gotoNext = 2944835i64;
                } else if (__value__ == (2944835i64)) {
                    //"file:///#L0"
                    if (((_r_40 != _sr_34) && (_r_40 < _tr_35 : Bool) : Bool)) {
                        _gotoNext = 2944857i64;
                    } else {
                        _gotoNext = 2944894i64;
                    };
                } else if (__value__ == (2944857i64)) {
                    _r_40 = go._internal.unicode.Unicode_simplefold.simpleFold(_r_40);
                    _gotoNext = 2944835i64;
                } else if (__value__ == (2944894i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1251"
                    if (_r_40 == (_tr_35)) {
                        _gotoNext = 2944905i64;
                    } else {
                        _gotoNext = 2944925i64;
                    };
                } else if (__value__ == (2944905i64)) {
                    0i64;
                    _gotoNext = 2943972i64;
                } else if (__value__ == (2944925i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1254"
                    return false;
                    _gotoNext = 2943972i64;
                } else if (__value__ == (2944978i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1258"
                    return (_s.length) == ((_t.length));
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
