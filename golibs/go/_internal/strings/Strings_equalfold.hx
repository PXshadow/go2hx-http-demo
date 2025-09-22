package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function equalFold(_s:go.GoString, _t:go.GoString):Bool {
        var _iterator_2779397 = 0i64;
        var _i_43:go.GoInt = (0 : go.GoInt);
        var _r_50:go.GoInt32 = (0 : go.GoInt32);
        var _sr_46:go.GoInt32 = (0 : go.GoInt32);
        var _values_2779384 = (new go.Slice<go.GoInt32>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoInt32>);
        var _keys_2779384 = (new go.Slice<go.GoInt>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoInt>);
        var _tr_45:go.GoUInt8 = (0 : go.GoUInt8);
        var _sr_44:go.GoUInt8 = (0 : go.GoUInt8);
        var _size_49:go.GoInt = (0 : go.GoInt);
        var _r_48:go.GoInt32 = (0 : go.GoInt32);
        var _tr_47:go.GoInt32 = (0 : go.GoInt32);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _i_43 = (0 : go.GoInt);
                    0i64;
                    _gotoNext = 2778899i64;
                } else if (__value__ == (2778899i64)) {
                    //"file:///#L0"
                    if (((_i_43 < (_s.length) : Bool) && (_i_43 < (_t.length) : Bool) : Bool)) {
                        _gotoNext = 2778935i64;
                    } else {
                        _gotoNext = 2779324i64;
                    };
                } else if (__value__ == (2778935i64)) {
                    _sr_44 = _s[(_i_43 : go.GoInt)];
                    _tr_45 = _t[(_i_43 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1117"
                    if (((_sr_44 | _tr_45 : go.GoUInt8) >= (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 2778991i64;
                    } else {
                        _gotoNext = 2779035i64;
                    };
                } else if (__value__ == (2778991i64)) {
                    _gotoNext = 2779349i64;
                } else if (__value__ == (2779035i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1122"
                    if (_tr_45 == (_sr_44)) {
                        _gotoNext = 2779047i64;
                    } else {
                        _gotoNext = 2779112i64;
                    };
                } else if (__value__ == (2779047i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1114"
                    _i_43++;
                    _gotoNext = 2778899i64;
                } else if (__value__ == (2779112i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1127"
                    if ((_tr_45 < _sr_44 : Bool)) {
                        _gotoNext = 2779123i64;
                    } else {
                        _gotoNext = 2779198i64;
                    };
                } else if (__value__ == (2779123i64)) {
                    {
                        final __tmp__0 = _sr_44;
                        final __tmp__1 = _tr_45;
                        _tr_45 = @:binopAssign __tmp__0;
                        _sr_44 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2779198i64;
                } else if (__value__ == (2779198i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1131"
                    if (((((65 : go.GoUInt8) <= _sr_44 : Bool) && (_sr_44 <= (90 : go.GoUInt8) : Bool) : Bool) && (_tr_45 == ((_sr_44 + (97 : go.GoUInt8) : go.GoUInt8) - (65 : go.GoUInt8) : go.GoUInt8)) : Bool)) {
                        _gotoNext = 2779244i64;
                    } else {
                        _gotoNext = 2779264i64;
                    };
                } else if (__value__ == (2779244i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1114"
                    _i_43++;
                    _gotoNext = 2778899i64;
                } else if (__value__ == (2779264i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1134"
                    return false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1114"
                    _i_43++;
                    _gotoNext = 2778899i64;
                } else if (__value__ == (2779324i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1137"
                    return (_s.length) == ((_t.length));
                    _gotoNext = 2779349i64;
                } else if (__value__ == (2779349i64)) {
                    _s = (_s.__slice__(_i_43) : go.GoString)?.__copy__();
                    _t = (_t.__slice__(_i_43) : go.GoString)?.__copy__();
                    _keys_2779384 = (new go.Slice<go.GoInt>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoInt>);
                    _values_2779384 = (new go.Slice<go.GoInt32>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoInt32>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1142"
                    if (_s != null) for (_key => _value in _s) {
                        _keys_2779384 = _keys_2779384.__append__(_key);
                        _values_2779384 = _values_2779384.__append__(_value);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1142"
                    if ((0i64 : go.GoInt) < (_keys_2779384.length)) {
                        _gotoNext = 2780315i64;
                    } else {
                        _gotoNext = 2780389i64;
                    };
                } else if (__value__ == (2779405i64)) {
                    _sr_46 = _values_2779384[@:invalid_index_invalid_type _iterator_2779397];
                    _keys_2779384[@:invalid_index_invalid_type _iterator_2779397];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1144"
                    if ((_t.length) == ((0 : go.GoInt))) {
                        _gotoNext = 2779474i64;
                    } else {
                        _gotoNext = 2779543i64;
                    };
                } else if (__value__ == (2779474i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1145"
                    return false;
                    _gotoNext = 2779543i64;
                } else if (__value__ == (2779543i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1150"
                    if ((_t[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
                        _gotoNext = 2779581i64;
                    } else {
                        _gotoNext = 2779621i64;
                    };
                } else if (__value__ == (2779581i64)) {
                    {
                        final __tmp__0 = (_t[(0 : go.GoInt)] : go.GoInt32);
                        final __tmp__1 = (_t.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        _tr_47 = @:binopAssign __tmp__0;
                        _t = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2779765i64;
                } else if (__value__ == (2779621i64)) {
                    _gotoNext = 2779621i64;
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_t?.__copy__());
                        _r_48 = @:tmpset0 __tmp__._0;
                        _size_49 = @:tmpset0 __tmp__._1;
                    };
                    {
                        final __tmp__0 = _r_48;
                        final __tmp__1 = (_t.__slice__(_size_49) : go.GoString)?.__copy__();
                        _tr_47 = @:binopAssign __tmp__0;
                        _t = @:binopAssign __tmp__1;
                    };
                    0i64;
                    _gotoNext = 2779765i64;
                } else if (__value__ == (2779765i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1160"
                    if (_tr_47 == (_sr_46)) {
                        _gotoNext = 2779777i64;
                    } else {
                        _gotoNext = 2779842i64;
                    };
                } else if (__value__ == (2779777i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1142"
                    _iterator_2779397++;
                    _gotoNext = 2780316i64;
                } else if (__value__ == (2779842i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1165"
                    if ((_tr_47 < _sr_46 : Bool)) {
                        _gotoNext = 2779853i64;
                    } else {
                        _gotoNext = 2779907i64;
                    };
                } else if (__value__ == (2779853i64)) {
                    {
                        final __tmp__0 = _sr_46;
                        final __tmp__1 = _tr_47;
                        _tr_47 = @:binopAssign __tmp__0;
                        _sr_46 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 2779907i64;
                } else if (__value__ == (2779907i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1169"
                    if ((_tr_47 < (128 : go.GoInt32) : Bool)) {
                        _gotoNext = 2779929i64;
                    } else {
                        _gotoNext = 2780182i64;
                    };
                } else if (__value__ == (2779929i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1171"
                    if (((((65 : go.GoInt32) <= _sr_46 : Bool) && (_sr_46 <= (90 : go.GoInt32) : Bool) : Bool) && (_tr_47 == ((_sr_46 + (97 : go.GoInt32) : go.GoInt32) - (65 : go.GoInt32) : go.GoInt32)) : Bool)) {
                        _gotoNext = 2780029i64;
                    } else {
                        _gotoNext = 2780052i64;
                    };
                } else if (__value__ == (2780029i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1142"
                    _iterator_2779397++;
                    _gotoNext = 2780316i64;
                } else if (__value__ == (2780052i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1174"
                    return false;
                    _gotoNext = 2780182i64;
                } else if (__value__ == (2780182i64)) {
                    _r_50 = go._internal.unicode.Unicode_simplefold.simpleFold(_sr_46);
                    0i64;
                    _gotoNext = 2780212i64;
                } else if (__value__ == (2780212i64)) {
                    //"file:///#L0"
                    if (((_r_50 != _sr_46) && (_r_50 < _tr_47 : Bool) : Bool)) {
                        _gotoNext = 2780234i64;
                    } else {
                        _gotoNext = 2780271i64;
                    };
                } else if (__value__ == (2780234i64)) {
                    _r_50 = go._internal.unicode.Unicode_simplefold.simpleFold(_r_50);
                    _gotoNext = 2780212i64;
                } else if (__value__ == (2780271i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1183"
                    if (_r_50 == (_tr_47)) {
                        _gotoNext = 2780282i64;
                    } else {
                        _gotoNext = 2780302i64;
                    };
                } else if (__value__ == (2780282i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1142"
                    _iterator_2779397++;
                    _gotoNext = 2780316i64;
                } else if (__value__ == (2780302i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1186"
                    return false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1142"
                    _iterator_2779397++;
                    _gotoNext = 2780316i64;
                } else if (__value__ == (2780315i64)) {
                    _gotoNext = 2780315i64;
                    _iterator_2779397 = 0i64;
                    _gotoNext = 2780316i64;
                } else if (__value__ == (2780316i64)) {
                    //"file:///#L0"
                    if (_iterator_2779397 < (_keys_2779384.length)) {
                        _gotoNext = 2779405i64;
                    } else {
                        _gotoNext = 2780389i64;
                    };
                } else if (__value__ == (2780389i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1190"
                    return (_t.length) == ((0 : go.GoInt));
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
