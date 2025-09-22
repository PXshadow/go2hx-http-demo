package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:keep @:allow(go._internal.fmt.Fmt.T_pp_asInterface) class T_pp_static_extension {
    @:keep
    @:tdfield
    static public function _doPrintln( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _a:go.Slice<go.AnyInterface>):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1219"
        if (_a != null) for (_argNum => _arg in _a) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1220"
            if ((_argNum > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1221"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((32 : go.GoUInt8));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1223"
            _p._printArg(_arg, (118 : go.GoInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1225"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((10 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function _doPrint( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _a:go.Slice<go.AnyInterface>):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _prevString = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1205"
        if (_a != null) for (_argNum => _arg in _a) {
            var _isString = (({
                final value = _arg;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (go._internal.reflect.Reflect_typeof.typeOf(_arg).kind() == (24u32 : go._internal.reflect.Reflect_kind.Kind)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1208"
            if ((((_argNum > (0 : go.GoInt) : Bool) && !_isString : Bool) && !_prevString : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1209"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((32 : go.GoUInt8));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1211"
            _p._printArg(_arg, (118 : go.GoInt32));
            _prevString = _isString;
        };
    }
    @:keep
    @:tdfield
    static public function _doPrintf( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _format:go.GoString, _a:go.Slice<go.AnyInterface>):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _simpleFormatBreak = false;
        var _formatLoopBreak = false;
        var _end_21:go.GoInt = (0 : go.GoInt);
        var _i_29:go.GoInt = (0 : go.GoInt);
        var _i_24:go.GoInt = (0 : go.GoInt);
        var _afterIndex_23:Bool = false;
        var _argNum_22:go.GoInt = (0 : go.GoInt);
        var _arg_30:go.AnyInterface = (null : go.AnyInterface);
        var _size_28:go.GoInt = (0 : go.GoInt);
        var _verb_27:go.GoInt32 = (0 : go.GoInt32);
        var _c_26:go.GoUInt8 = (0 : go.GoUInt8);
        var _lasti_25:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _end_21 = (_format.length);
                    _argNum_22 = (0 : go.GoInt);
                    _afterIndex_23 = false;
                    (@:checkr _p ?? throw "null pointer dereference")._reordered = false;
                    _gotoNext = 4748189i64;
                } else if (__value__ == (4748189i64)) {
                    _gotoNext = 4748201i64;
                } else if (__value__ == (4748201i64)) {
                    _i_24 = (0 : go.GoInt);
                    _formatLoopBreak = false;
                    _gotoNext = 4748202i64;
                } else if (__value__ == (4748202i64)) {
                    //"file:///#L0"
                    if (!_formatLoopBreak && ((_i_24 < _end_21 : Bool))) {
                        _gotoNext = 4748223i64;
                    } else {
                        _gotoNext = 4752033i64;
                    };
                } else if (__value__ == (4748223i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._goodArgNum = true;
                    _lasti_25 = _i_24;
                    0i64;
                    _gotoNext = 4748262i64;
                } else if (__value__ == (4748262i64)) {
                    //"file:///#L0"
                    if (((_i_24 < _end_21 : Bool) && (_format[(_i_24 : go.GoInt)] != (37 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4748294i64;
                    } else {
                        _gotoNext = 4748309i64;
                    };
                } else if (__value__ == (4748294i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1031"
                    _i_24++;
                    _gotoNext = 4748262i64;
                } else if (__value__ == (4748309i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1033"
                    if ((_i_24 > _lasti_25 : Bool)) {
                        _gotoNext = 4748322i64;
                    } else {
                        _gotoNext = 4748368i64;
                    };
                } else if (__value__ == (4748322i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1034"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_format.__slice__(_lasti_25, _i_24) : go.GoString)?.__copy__());
                    _gotoNext = 4748368i64;
                } else if (__value__ == (4748368i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1036"
                    if ((_i_24 >= _end_21 : Bool)) {
                        _gotoNext = 4748380i64;
                    } else {
                        _gotoNext = 4748456i64;
                    };
                } else if (__value__ == (4748380i64)) {
                    _gotoNext = 4752033i64;
                } else if (__value__ == (4748456i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1042"
                    _i_24++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1045"
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._clearflags();
                    _gotoNext = 4748506i64;
                } else if (__value__ == (4748506i64)) {
                    0i64;
                    _simpleFormatBreak = false;
                    _gotoNext = 4748522i64;
                } else if (__value__ == (4748522i64)) {
                    //"file:///#L0"
                    if (!_simpleFormatBreak && ((_i_24 < _end_21 : Bool))) {
                        _gotoNext = 4748541i64;
                    } else {
                        _gotoNext = 4749576i64;
                    };
                } else if (__value__ == (4748537i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1047"
                    _i_24++;
                    _gotoNext = 4748522i64;
                } else if (__value__ == (4748541i64)) {
                    _c_26 = _format[(_i_24 : go.GoInt)];
                    _gotoNext = 4748564i64;
                } else if (__value__ == (4748564i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1049"
                    {
                        final __value__ = _c_26;
                        if (__value__ == ((35 : go.GoUInt8))) {
                            _gotoNext = 4748578i64;
                        } else if (__value__ == ((48 : go.GoUInt8))) {
                            _gotoNext = 4748614i64;
                        } else if (__value__ == ((43 : go.GoUInt8))) {
                            _gotoNext = 4748697i64;
                        } else if (__value__ == ((45 : go.GoUInt8))) {
                            _gotoNext = 4748732i64;
                        } else if (__value__ == ((32 : go.GoUInt8))) {
                            _gotoNext = 4748830i64;
                        } else {
                            _gotoNext = 4748866i64;
                        };
                    };
                } else if (__value__ == (4748578i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp = true;
                    _gotoNext = 4748537i64;
                } else if (__value__ == (4748614i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._zero = !(@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._minus;
                    _gotoNext = 4748537i64;
                } else if (__value__ == (4748697i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus = true;
                    _gotoNext = 4748537i64;
                } else if (__value__ == (4748732i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._minus = true;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._zero = false;
                    _gotoNext = 4748537i64;
                } else if (__value__ == (4748830i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._space = true;
                    _gotoNext = 4748537i64;
                } else if (__value__ == (4748866i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1064"
                    if (((((97 : go.GoUInt8) <= _c_26 : Bool) && (_c_26 <= (122 : go.GoUInt8) : Bool) : Bool) && (_argNum_22 < (_a.length) : Bool) : Bool)) {
                        _gotoNext = 4749043i64;
                    } else {
                        _gotoNext = 4749501i64;
                    };
                } else if (__value__ == (4749043i64)) {
                    _gotoNext = 4749050i64;
                } else if (__value__ == (4749050i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1065"
                    {
                        final __value__ = _c_26;
                        if (__value__ == ((119 : go.GoUInt8))) {
                            _gotoNext = 4749066i64;
                        } else if (__value__ == ((118 : go.GoUInt8))) {
                            _gotoNext = 4749151i64;
                        } else {
                            _gotoNext = 4749336i64;
                        };
                    };
                } else if (__value__ == (4749066i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._wrappedErrs = ((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs.__append__(_argNum_22) : go.Slice<go.GoInt>);
                    _gotoNext = 4749151i64;
                } else if (__value__ == (4749151i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV = (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp = false;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plusV = (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus = false;
                    _gotoNext = 4749336i64;
                } else if (__value__ == (4749336i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1077"
                    _p._printArg(_a[(_argNum_22 : go.GoInt)], (_c_26 : go.GoInt32));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1078"
                    _argNum_22++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1079"
                    _i_24++;
                    _gotoNext = 4748202i64;
                } else if (__value__ == (4749501i64)) {
                    _simpleFormatBreak = true;
                    _gotoNext = 4748522i64;
                } else if (__value__ == (4749576i64)) {
                    {
                        var __tmp__ = _p._argNumber(_argNum_22, _format?.__copy__(), _i_24, (_a.length));
                        _argNum_22 = @:tmpset0 __tmp__._0;
                        _i_24 = @:tmpset0 __tmp__._1;
                        _afterIndex_23 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1091"
                    if (((_i_24 < _end_21 : Bool) && (_format[(_i_24 : go.GoInt)] == (42 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4749696i64;
                    } else {
                        _gotoNext = 4750103i64;
                    };
                } else if (__value__ == (4749696i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1092"
                    _i_24++;
                    {
                        var __tmp__ = go._internal.fmt.Fmt__intfromarg._intFromArg(_a, _argNum_22);
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._wid = @:tmpset0 __tmp__._0;
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._widPresent = @:tmpset0 __tmp__._1;
                        _argNum_22 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1095"
                    if (!(@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._widPresent) {
                        _gotoNext = 4749793i64;
                    } else {
                        _gotoNext = 4749936i64;
                    };
                } else if (__value__ == (4749793i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1096"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!(BADWIDTH)" : go.GoString));
                    _gotoNext = 4749936i64;
                } else if (__value__ == (4749936i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1101"
                    if (((@:checkr _p ?? throw "null pointer dereference")._fmt._wid < (0 : go.GoInt) : Bool)) {
                        _gotoNext = 4749953i64;
                    } else {
                        _gotoNext = 4750075i64;
                    };
                } else if (__value__ == (4749953i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._wid = -(@:checkr _p ?? throw "null pointer dereference")._fmt._wid;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._minus = true;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._zero = false;
                    _gotoNext = 4750075i64;
                } else if (__value__ == (4750075i64)) {
                    _afterIndex_23 = false;
                    _gotoNext = 4750281i64;
                } else if (__value__ == (4750103i64)) {
                    _gotoNext = 4750103i64;
                    {
                        var __tmp__ = go._internal.fmt.Fmt__parsenum._parsenum(_format?.__copy__(), _i_24, _end_21);
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._wid = @:tmpset0 __tmp__._0;
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._widPresent = @:tmpset0 __tmp__._1;
                        _i_24 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1109"
                    if ((_afterIndex_23 && (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._widPresent : Bool)) {
                        _gotoNext = 4750203i64;
                    } else {
                        _gotoNext = 4750281i64;
                    };
                } else if (__value__ == (4750203i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._goodArgNum = false;
                    _gotoNext = 4750281i64;
                } else if (__value__ == (4750281i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1115"
                    if ((((_i_24 + (1 : go.GoInt) : go.GoInt) < _end_21 : Bool) && (_format[(_i_24 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4750314i64;
                    } else {
                        _gotoNext = 4750962i64;
                    };
                } else if (__value__ == (4750314i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1116"
                    _i_24++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1117"
                    if (_afterIndex_23) {
                        _gotoNext = 4750340i64;
                    } else {
                        _gotoNext = 4750388i64;
                    };
                } else if (__value__ == (4750340i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._goodArgNum = false;
                    _gotoNext = 4750388i64;
                } else if (__value__ == (4750388i64)) {
                    {
                        var __tmp__ = _p._argNumber(_argNum_22, _format?.__copy__(), _i_24, (_a.length));
                        _argNum_22 = @:tmpset0 __tmp__._0;
                        _i_24 = @:tmpset0 __tmp__._1;
                        _afterIndex_23 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1121"
                    if (((_i_24 < _end_21 : Bool) && (_format[(_i_24 : go.GoInt)] == (42 : go.GoUInt8)) : Bool)) {
                        _gotoNext = 4750485i64;
                    } else {
                        _gotoNext = 4750800i64;
                    };
                } else if (__value__ == (4750485i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1122"
                    _i_24++;
                    {
                        var __tmp__ = go._internal.fmt.Fmt__intfromarg._intFromArg(_a, _argNum_22);
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._prec = @:tmpset0 __tmp__._0;
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent = @:tmpset0 __tmp__._1;
                        _argNum_22 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1125"
                    if (((@:checkr _p ?? throw "null pointer dereference")._fmt._prec < (0 : go.GoInt) : Bool)) {
                        _gotoNext = 4750636i64;
                    } else {
                        _gotoNext = 4750699i64;
                    };
                } else if (__value__ == (4750636i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._prec = (0 : go.GoInt);
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent = false;
                    _gotoNext = 4750699i64;
                } else if (__value__ == (4750699i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1129"
                    if (!(@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent) {
                        _gotoNext = 4750721i64;
                    } else {
                        _gotoNext = 4750771i64;
                    };
                } else if (__value__ == (4750721i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1130"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!(BADPREC)" : go.GoString));
                    _gotoNext = 4750771i64;
                } else if (__value__ == (4750771i64)) {
                    _afterIndex_23 = false;
                    _gotoNext = 4750962i64;
                } else if (__value__ == (4750800i64)) {
                    _gotoNext = 4750800i64;
                    {
                        var __tmp__ = go._internal.fmt.Fmt__parsenum._parsenum(_format?.__copy__(), _i_24, _end_21);
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._prec = @:tmpset0 __tmp__._0;
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent = @:tmpset0 __tmp__._1;
                        _i_24 = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1135"
                    if (!(@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent) {
                        _gotoNext = 4750892i64;
                    } else {
                        _gotoNext = 4750962i64;
                    };
                } else if (__value__ == (4750892i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._prec = (0 : go.GoInt);
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent = true;
                    _gotoNext = 4750962i64;
                } else if (__value__ == (4750962i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1142"
                    if (!_afterIndex_23) {
                        _gotoNext = 4750977i64;
                    } else {
                        _gotoNext = 4751052i64;
                    };
                } else if (__value__ == (4750977i64)) {
                    {
                        var __tmp__ = _p._argNumber(_argNum_22, _format?.__copy__(), _i_24, (_a.length));
                        _argNum_22 = @:tmpset0 __tmp__._0;
                        _i_24 = @:tmpset0 __tmp__._1;
                        _afterIndex_23 = @:tmpset0 __tmp__._2;
                    };
                    _gotoNext = 4751052i64;
                } else if (__value__ == (4751052i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1146"
                    if ((_i_24 >= _end_21 : Bool)) {
                        _gotoNext = 4751064i64;
                    } else {
                        _gotoNext = 4751117i64;
                    };
                } else if (__value__ == (4751064i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1147"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!(NOVERB)" : go.GoString));
                    _gotoNext = 4752033i64;
                } else if (__value__ == (4751117i64)) {
                    {
                        final __tmp__0 = (_format[(_i_24 : go.GoInt)] : go.GoInt32);
                        final __tmp__1 = (1 : go.GoInt);
                        _verb_27 = @:binopAssign __tmp__0;
                        _size_28 = @:binopAssign __tmp__1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1152"
                    if ((_verb_27 >= (128 : go.GoInt32) : Bool)) {
                        _gotoNext = 4751177i64;
                    } else {
                        _gotoNext = 4751237i64;
                    };
                } else if (__value__ == (4751177i64)) {
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_format.__slice__(_i_24) : go.GoString)?.__copy__());
                        _verb_27 = @:tmpset0 __tmp__._0;
                        _size_28 = @:tmpset0 __tmp__._1;
                    };
                    _gotoNext = 4751237i64;
                } else if (__value__ == (4751237i64)) {
                    _i_24 = (_i_24 + (_size_28) : go.GoInt);
                    _gotoNext = 4751250i64;
                } else if (__value__ == (4751250i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1157"
                    if (_verb_27 == ((37 : go.GoInt32))) {
                        _gotoNext = 4751261i64;
                    } else if (!(@:checkr _p ?? throw "null pointer dereference")._goodArgNum) {
                        _gotoNext = 4751371i64;
                    } else if ((_argNum_22 >= (_a.length) : Bool)) {
                        _gotoNext = 4751414i64;
                    } else if (_verb_27 == ((119 : go.GoInt32))) {
                        _gotoNext = 4751517i64;
                    } else if (_verb_27 == ((118 : go.GoInt32))) {
                        _gotoNext = 4751601i64;
                    } else {
                        _gotoNext = 4751781i64;
                    };
                } else if (__value__ == (4751261i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1159"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((37 : go.GoUInt8));
                    _gotoNext = 4748202i64;
                } else if (__value__ == (4751371i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1161"
                    _p._badArgNum(_verb_27);
                    _gotoNext = 4748202i64;
                } else if (__value__ == (4751414i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1163"
                    _p._missingArg(_verb_27);
                    _gotoNext = 4748202i64;
                } else if (__value__ == (4751517i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._wrappedErrs = ((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs.__append__(_argNum_22) : go.Slice<go.GoInt>);
                    _gotoNext = 4751601i64;
                } else if (__value__ == (4751601i64)) {
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV = (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp = false;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plusV = (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus;
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus = false;
                    _gotoNext = 4751781i64;
                } else if (__value__ == (4751781i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1176"
                    _p._printArg(_a[(_argNum_22 : go.GoInt)], _verb_27);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1177"
                    _argNum_22++;
                    _gotoNext = 4748202i64;
                } else if (__value__ == (4752033i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1184"
                    if ((!(@:checkr _p ?? throw "null pointer dereference")._reordered && (_argNum_22 < (_a.length) : Bool) : Bool)) {
                        _gotoNext = 4752068i64;
                    } else {
                        _gotoNext = 4752424i64;
                    };
                } else if (__value__ == (4752068i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1185"
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._clearflags();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1186"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!(EXTRA " : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1187"
                    if ((0i64 : go.GoInt) < ((_a.__slice__(_argNum_22) : go.Slice<go.AnyInterface>).length)) {
                        _gotoNext = 4752395i64;
                    } else {
                        _gotoNext = 4752400i64;
                    };
                } else if (__value__ == (4752130i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1187"
                    _i_29++;
                    _gotoNext = 4752396i64;
                } else if (__value__ == (4752157i64)) {
                    _arg_30 = (_a.__slice__(_argNum_22) : go.Slice<go.AnyInterface>)[(_i_29 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1188"
                    if ((_i_29 > (0 : go.GoInt) : Bool)) {
                        _gotoNext = 4752171i64;
                    } else {
                        _gotoNext = 4752221i64;
                    };
                } else if (__value__ == (4752171i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1189"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((", " : go.GoString));
                    _gotoNext = 4752221i64;
                } else if (__value__ == (4752221i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1191"
                    if (({
                        final value = _arg_30;
                        (value == null || (value : Dynamic).__nil__);
                    })) {
                        _gotoNext = 4752235i64;
                    } else {
                        _gotoNext = 4752285i64;
                    };
                } else if (__value__ == (4752235i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1192"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<nil>" : go.GoString));
                    _gotoNext = 4752130i64;
                } else if (__value__ == (4752285i64)) {
                    _gotoNext = 4752285i64;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1194"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((go._internal.reflect.Reflect_typeof.typeOf(_arg_30).string() : go.GoString)?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1195"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((61 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1196"
                    _p._printArg(_arg_30, (118 : go.GoInt32));
                    0i64;
                    _gotoNext = 4752130i64;
                } else if (__value__ == (4752395i64)) {
                    _gotoNext = 4752395i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = (_a.__slice__(_argNum_22) : go.Slice<go.AnyInterface>)[(0i64 : go.GoInt)];
                        _i_29 = @:binopAssign __tmp__0;
                        _arg_30 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 4752396i64;
                } else if (__value__ == (4752396i64)) {
                    //"file:///#L0"
                    if (_i_29 < ((_a.__slice__(_argNum_22) : go.Slice<go.AnyInterface>).length)) {
                        _gotoNext = 4752157i64;
                    } else {
                        _gotoNext = 4752400i64;
                    };
                } else if (__value__ == (4752400i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1199"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((41 : go.GoUInt8));
                    _gotoNext = 4752424i64;
                } else if (__value__ == (4752424i64)) {
                    _gotoNext = -1i64;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _missingArg( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1016"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1017"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeRune(_verb);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1018"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(MISSING)" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function _badArgNum( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1010"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1011"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeRune(_verb);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1012"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(BADINDEX)" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function _argNumber( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _argNum:go.GoInt, _format:go.GoString, _i:go.GoInt, _numArgs:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _newArgNum = (0 : go.GoInt), _newi = (0 : go.GoInt), _found = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L997"
        if ((((_format.length) <= _i : Bool) || (_format[(_i : go.GoInt)] != (91 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L998"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : _argNum, _1 : _i, _2 : false };
                _newArgNum = __tmp__._0;
                _newi = __tmp__._1;
                _found = __tmp__._2;
                __tmp__;
            };
        };
        (@:checkr _p ?? throw "null pointer dereference")._reordered = true;
        var __tmp__ = go._internal.fmt.Fmt__parseargnumber._parseArgNumber((_format.__slice__(_i) : go.GoString)?.__copy__()), _index:go.GoInt = __tmp__._0, _wid:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1002"
        if (((_ok && ((0 : go.GoInt) <= _index : Bool) : Bool) && (_index < _numArgs : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1003"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : _index, _1 : (_i + _wid : go.GoInt), _2 : true };
                _newArgNum = __tmp__._0;
                _newi = __tmp__._1;
                _found = __tmp__._2;
                __tmp__;
            };
        };
        (@:checkr _p ?? throw "null pointer dereference")._goodArgNum = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L1006"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : _argNum, _1 : (_i + _wid : go.GoInt), _2 : _ok };
            _newArgNum = __tmp__._0;
            _newi = __tmp__._1;
            _found = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _printValue( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _value:go._internal.reflect.Reflect_value.Value, _verb:go.GoInt32, _depth:go.GoInt):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L768"
        if ((((_depth > (0 : go.GoInt) : Bool) && _value.isValid() : Bool) && _value.canInterface() : Bool)) {
            (@:checkr _p ?? throw "null pointer dereference")._arg = _value.interface_();
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L770"
            if (_p._handleMethods(_verb)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L771"
                return;
            };
        };
        (@:checkr _p ?? throw "null pointer dereference")._arg = (null : go.AnyInterface);
        (@:checkr _p ?? throw "null pointer dereference")._value = _value?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L777"
        {
            var _f = (_value?.__copy__() : go._internal.reflect.Reflect_value.Value);
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = _value.kind();
                        if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (0u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L779"
                            if (_depth == ((0 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L780"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<invalid reflect.Value>" : go.GoString));
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L782"
                                {
                                    final __value__ = _verb;
                                    if (__value__ == ((118 : go.GoInt32))) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L784"
                                        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<nil>" : go.GoString));
                                    } else {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L786"
                                        _p._badVerb(_verb);
                                    };
                                };
                            };
                            break;
                            break;
                        } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (1u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L790"
                            _p._fmtBool(_f.bool_(), _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L792"
                            _p._fmtInteger((_f.int_() : go.GoUInt64), true, _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (__value__ == ((7u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((12u32 : go._internal.reflect.Reflect_kind.Kind))))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L794"
                            _p._fmtInteger(_f.uint(), false, _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 4 || (__switchIndex__ == -1 && (__value__ == (13u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L796"
                            _p._fmtFloat(_f.float_(), (32 : go.GoInt), _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 5 || (__switchIndex__ == -1 && (__value__ == (14u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L798"
                            _p._fmtFloat(_f.float_(), (64 : go.GoInt), _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 6 || (__switchIndex__ == -1 && (__value__ == (15u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L800"
                            _p._fmtComplex(_f.complex(), (64 : go.GoInt), _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 7 || (__switchIndex__ == -1 && (__value__ == (16u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L802"
                            _p._fmtComplex(_f.complex(), (128 : go.GoInt), _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 8 || (__switchIndex__ == -1 && (__value__ == (24u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L804"
                            _p._fmtString((_f.string() : go.GoString)?.__copy__(), _verb);
                            break;
                            break;
                        } else if (__switchIndex__ == 9 || (__switchIndex__ == -1 && (__value__ == (21u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L806"
                            if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L807"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_f.type().string() : go.GoString)?.__copy__());
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L808"
                                if (_f.isNil()) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L809"
                                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(nil)" : go.GoString));
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L810"
                                    return;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L812"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((123 : go.GoUInt8));
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L814"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("map[" : go.GoString));
                            };
                            var _sorted = go._internal.internal.fmtsort.Fmtsort_sort.sort(_f?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L817"
                            if ((@:checkr _sorted ?? throw "null pointer dereference").key != null) for (_i => _key in (@:checkr _sorted ?? throw "null pointer dereference").key) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L818"
                                if ((_i > (0 : go.GoInt) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L819"
                                    if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L820"
                                        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((", " : go.GoString));
                                    } else {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L822"
                                        (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((32 : go.GoUInt8));
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L825"
                                _p._printValue(_key?.__copy__(), _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L826"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((58 : go.GoUInt8));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L827"
                                _p._printValue((@:checkr _sorted ?? throw "null pointer dereference").value[(_i : go.GoInt)], _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L829"
                            if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L830"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((125 : go.GoUInt8));
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L832"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((93 : go.GoUInt8));
                            };
                            break;
                            break;
                        } else if (__switchIndex__ == 10 || (__switchIndex__ == -1 && (__value__ == (25u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L835"
                            if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L836"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_f.type().string() : go.GoString)?.__copy__());
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L838"
                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((123 : go.GoUInt8));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L839"
                            {
                                var _i = (0 : go.GoInt);
                                while ((_i < _f.numField() : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L840"
                                    if ((_i > (0 : go.GoInt) : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L841"
                                        if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L842"
                                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((", " : go.GoString));
                                        } else {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L844"
                                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((32 : go.GoUInt8));
                                        };
                                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L847"
                                    if (((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plusV || (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L848"
                                        {
                                            var _name = (_f.type().field(_i).name.__copy__() : go.GoString);
                                            if (_name != ((go.Go.str() : go.GoString))) {
                                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L849"
                                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(_name.__copy__());
                                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L850"
                                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((58 : go.GoUInt8));
                                            };
                                        };
                                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L853"
                                    _p._printValue(go._internal.fmt.Fmt__getfield._getField(_f.__copy__(), _i).__copy__(), _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                                    _i++;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L855"
                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((125 : go.GoUInt8));
                            break;
                            break;
                        } else if (__switchIndex__ == 11 || (__switchIndex__ == -1 && (__value__ == (20u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            var _value = (_f.elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L858"
                            if (!_value.isValid()) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L859"
                                if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L860"
                                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_f.type().string() : go.GoString)?.__copy__());
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L861"
                                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(nil)" : go.GoString));
                                } else {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L863"
                                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<nil>" : go.GoString));
                                };
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L866"
                                _p._printValue(_value?.__copy__(), _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                            };
                            break;
                            break;
                        } else if (__switchIndex__ == 12 || (__switchIndex__ == -1 && (__value__ == ((17u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L869"
                            {
                                final __value__ = _verb;
                                if (__value__ == ((115 : go.GoInt32)) || __value__ == ((113 : go.GoInt32)) || __value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32))) {
                                    var _t = (_f.type() : go._internal.reflect.Reflect_type_.Type_);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L873"
                                    if (_t.elem().kind() == ((8u32 : go._internal.reflect.Reflect_kind.Kind))) {
                                        var _bytes:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L875"
                                        if (_f.kind() == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                                            _bytes = _f.bytes();
                                        } else if (_f.canAddr()) {
                                            _bytes = _f.slice((0 : go.GoInt), _f.len()).bytes();
                                        } else {
                                            _bytes = (new go.Slice<go.GoUInt8>((_f.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L884"
                                            if (_bytes != null) for (_i => _ in _bytes) {
                                                _bytes[(_i : go.GoInt)] = (_f.index(_i).uint() : go.GoUInt8);
                                            };
                                        };
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L888"
                                        _p._fmtBytes(_bytes, _verb, (_t.string() : go.GoString)?.__copy__());
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L889"
                                        return;
                                    };
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L892"
                            if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L893"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_f.type().string() : go.GoString)?.__copy__());
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L894"
                                if (((_f.kind() == (23u32 : go._internal.reflect.Reflect_kind.Kind)) && _f.isNil() : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L895"
                                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(nil)" : go.GoString));
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L896"
                                    return;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L898"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((123 : go.GoUInt8));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L899"
                                {
                                    var _i = (0 : go.GoInt);
                                    while ((_i < _f.len() : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L900"
                                        if ((_i > (0 : go.GoInt) : Bool)) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L901"
                                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((", " : go.GoString));
                                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L903"
                                        _p._printValue(_f.index(_i).__copy__(), _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                                        _i++;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L905"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((125 : go.GoUInt8));
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L907"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((91 : go.GoUInt8));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L908"
                                {
                                    var _i = (0 : go.GoInt);
                                    while ((_i < _f.len() : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L909"
                                        if ((_i > (0 : go.GoInt) : Bool)) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L910"
                                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((32 : go.GoUInt8));
                                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L912"
                                        _p._printValue(_f.index(_i).__copy__(), _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                                        _i++;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L914"
                                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((93 : go.GoUInt8));
                            };
                            break;
                            break;
                        } else if (__switchIndex__ == 13 || (__switchIndex__ == -1 && (__value__ == (22u32 : go._internal.reflect.Reflect_kind.Kind)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L919"
                            if (((_depth == (0 : go.GoInt)) && (_f.pointer() != (new go.GoUIntptr(0) : go.GoUIntptr)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L920"
                                {
                                    var _a = (_f.elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
                                    {
                                        final __value__ = _a.kind();
                                        if (__value__ == ((17u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((21u32 : go._internal.reflect.Reflect_kind.Kind))) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L922"
                                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((38 : go.GoUInt8));
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L923"
                                            _p._printValue(_a?.__copy__(), _verb, (_depth + (1 : go.GoInt) : go.GoInt));
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L924"
                                            return;
                                        };
                                    };
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L927"
                            @:fallthrough {
                                __switchIndex__ = 14;
                                __run__ = true;
                                continue;
                            };
                            break;
                        } else if (__switchIndex__ == 14 || (__switchIndex__ == -1 && (__value__ == ((18u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((19u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((26u32 : go._internal.reflect.Reflect_kind.Kind))))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L929"
                            _p._fmtPointer(_f?.__copy__(), _verb);
                            break;
                            break;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L931"
                            _p._unknownType(_f?.__copy__());
                            break;
                        };
                    };
                    break;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _printArg( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _arg:go.AnyInterface, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        (@:checkr _p ?? throw "null pointer dereference")._arg = _arg;
        (@:checkr _p ?? throw "null pointer dereference")._value = (new go._internal.reflect.Reflect_value.Value() : go._internal.reflect.Reflect_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L685"
        if (({
            final value = _arg;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L686"
            {
                final __value__ = _verb;
                if (__value__ == ((84 : go.GoInt32)) || __value__ == ((118 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L688"
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._padString(("<nil>" : go.GoString));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L690"
                    _p._badVerb(_verb);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L692"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L697"
        {
            final __value__ = _verb;
            if (__value__ == ((84 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L699"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtS((go._internal.reflect.Reflect_typeof.typeOf(_arg).string() : go.GoString)?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L700"
                return;
            } else if (__value__ == ((112 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L702"
                _p._fmtPointer(go._internal.reflect.Reflect_valueof.valueOf(_arg)?.__copy__(), (112 : go.GoInt32));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L703"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L707"
        {
            final __type__ = _arg;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(bool_kind))) {
                var _f:Bool = __type__ == null ? false : __type__.__underlying__() == null ? false : go.Go.fromAsInterfaceToValue(__type__ == null ? false : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L709"
                _p._fmtBool(_f, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(float32_kind))) {
                var _f:go.GoFloat32 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L711"
                _p._fmtFloat((_f : go.GoFloat64), (32 : go.GoInt), _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(float64_kind))) {
                var _f:go.GoFloat64 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L713"
                _p._fmtFloat(_f, (64 : go.GoInt), _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(complex64_kind))) {
                var _f:go.GoComplex64 = __type__ == null ? new go.GoComplex64(0, 0) : __type__.__underlying__() == null ? new go.GoComplex64(0, 0) : go.Go.fromAsInterfaceToValue(__type__ == null ? new go.GoComplex64(0, 0) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L715"
                _p._fmtComplex((_f : go.GoComplex128), (64 : go.GoInt), _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(complex128_kind))) {
                var _f:go.GoComplex128 = __type__ == null ? new go.GoComplex128(0, 0) : __type__.__underlying__() == null ? new go.GoComplex128(0, 0) : go.Go.fromAsInterfaceToValue(__type__ == null ? new go.GoComplex128(0, 0) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L717"
                _p._fmtComplex(_f, (128 : go.GoInt), _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int_kind))) {
                var _f:go.GoInt = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L719"
                _p._fmtInteger((_f : go.GoUInt64), true, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int8_kind))) {
                var _f:go.GoInt8 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L721"
                _p._fmtInteger((_f : go.GoUInt64), true, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int16_kind))) {
                var _f:go.GoInt16 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L723"
                _p._fmtInteger((_f : go.GoUInt64), true, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int32_kind))) {
                var _f:go.GoInt32 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L725"
                _p._fmtInteger((_f : go.GoUInt64), true, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(int64_kind))) {
                var _f:go.GoInt64 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L727"
                _p._fmtInteger((_f : go.GoUInt64), true, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint_kind))) {
                var _f:go.GoUInt = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L729"
                _p._fmtInteger((_f : go.GoUInt64), false, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint8_kind))) {
                var _f:go.GoUInt8 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L731"
                _p._fmtInteger((_f : go.GoUInt64), false, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint16_kind))) {
                var _f:go.GoUInt16 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L733"
                _p._fmtInteger((_f : go.GoUInt64), false, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint32_kind))) {
                var _f:go.GoUInt32 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L735"
                _p._fmtInteger((_f : go.GoUInt64), false, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uint64_kind))) {
                var _f:go.GoUInt64 = __type__ == null ? 0 : __type__.__underlying__() == null ? 0 : go.Go.fromAsInterfaceToValue(__type__ == null ? 0 : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L737"
                _p._fmtInteger(_f, false, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(uintptr_kind))) {
                var _f:go.GoUIntptr = __type__ == null ? new go.GoUIntptr(0) : __type__.__underlying__() == null ? new go.GoUIntptr(0) : go.Go.fromAsInterfaceToValue(__type__ == null ? new go.GoUIntptr(0) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L739"
                _p._fmtInteger((_f : go.GoUInt64), false, _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(string_kind))) {
                var _f:go.GoString = __type__ == null ? "" : __type__.__underlying__() == null ? "" : go.Go.fromAsInterfaceToValue(__type__ == null ? "" : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L741"
                _p._fmtString(_f?.__copy__(), _verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                var _f:go.Slice<go.GoUInt8> = __type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Slice<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Slice<go.GoUInt8>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L743"
                _p._fmtBytes(_f, _verb, ("[]byte" : go.GoString));
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue)) {
                var _f:go._internal.reflect.Reflect_value.Value = __type__ == null ? ({} : go._internal.reflect.Reflect_value.Value) : __type__.__underlying__() == null ? ({} : go._internal.reflect.Reflect_value.Value) : go.Go.fromAsInterfaceToValue(__type__ == null ? ({} : go._internal.reflect.Reflect_value.Value) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L747"
                if ((_f.isValid() && _f.canInterface() : Bool)) {
                    (@:checkr _p ?? throw "null pointer dereference")._arg = _f.interface_();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L749"
                    if (_p._handleMethods(_verb)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L750"
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L753"
                _p._printValue(_f?.__copy__(), _verb, (0 : go.GoInt));
            } else {
                var _f:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L756"
                if (!_p._handleMethods(_verb)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L759"
                    _p._printValue(go._internal.reflect.Reflect_valueof.valueOf(_f)?.__copy__(), _verb, (0 : go.GoInt));
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _handleMethods( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _verb:go.GoInt32):Bool {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _handled = false;
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L622"
            if ((@:checkr _p ?? throw "null pointer dereference")._erroring) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L623"
                return _handled;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L625"
            if (_verb == ((119 : go.GoInt32))) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert((@:checkr _p ?? throw "null pointer dereference")._arg, _internal.gotype.Gotype___type__godoterror.__type__godotError) : go.Error), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Error), _1 : false };
                }, __0 = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L628"
                if ((!_ok || !(@:checkr _p ?? throw "null pointer dereference")._wrapErrs : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L629"
                    _p._badVerb(_verb);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L630"
                    return _handled = true;
                };
                _verb = (118 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L637"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert((@:checkr _p ?? throw "null pointer dereference")._arg, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_formatterdotformatter.__type__godot_internaldotfmtdotFmt_formatterdotFormatter) : go._internal.fmt.Fmt_formatter.Formatter), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.fmt.Fmt_formatter.Formatter), _1 : false };
                }, _formatter = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    _handled = true;
                    {
                        var _a0 = (@:checkr _p ?? throw "null pointer dereference")._arg;
                        var _a1 = _verb;
                        var _a2 = ("Format" : go.GoString);
                        final __f__ = _p._catchPanic;
                        __deferstack__.unshift({ ran : false, f : () -> __f__(_a0, _a1, _a2?.__copy__()) });
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L640"
                    _formatter.format(go.Go.asInterface(_p, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ppdott_pp.__type__godot_internaldotfmtdotFmt_t_ppdotT_pp })), _verb);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L641"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _handled;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L645"
            if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L646"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert((@:checkr _p ?? throw "null pointer dereference")._arg, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_gostringerdotgostringer.__type__godot_internaldotfmtdotFmt_gostringerdotGoStringer) : go._internal.fmt.Fmt_gostringer.GoStringer), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go._internal.fmt.Fmt_gostringer.GoStringer), _1 : false };
                    }, _stringer = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        _handled = true;
                        {
                            var _a0 = (@:checkr _p ?? throw "null pointer dereference")._arg;
                            var _a1 = _verb;
                            var _a2 = ("GoString" : go.GoString);
                            final __f__ = _p._catchPanic;
                            __deferstack__.unshift({ ran : false, f : () -> __f__(_a0, _a1, _a2?.__copy__()) });
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L650"
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtS(_stringer.goString()?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L651"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _handled;
                        };
                    };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L657"
                {
                    final __value__ = _verb;
                    if (__value__ == ((118 : go.GoInt32)) || __value__ == ((115 : go.GoInt32)) || __value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32)) || __value__ == ((113 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L663"
                        {
                            final __type__ = (@:checkr _p ?? throw "null pointer dereference")._arg;
                            if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godoterror.__type__godotError)) {
                                var _v:go.Error = __type__ == null ? (null : go.Error) : __type__.__underlying__() == null ? (null : go.Error) : __type__ == null ? (null : go.Error) : __type__.__underlying__().value;
                                _handled = true;
                                {
                                    var _a0 = (@:checkr _p ?? throw "null pointer dereference")._arg;
                                    var _a1 = _verb;
                                    var _a2 = ("Error" : go.GoString);
                                    final __f__ = _p._catchPanic;
                                    __deferstack__.unshift({ ran : false, f : () -> __f__(_a0, _a1, _a2?.__copy__()) });
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L667"
                                _p._fmtString(_v.error()?.__copy__(), _verb);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L668"
                                {
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return _handled;
                                };
                            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_stringerdotstringer.__type__godot_internaldotfmtdotFmt_stringerdotStringer)) {
                                var _v:go._internal.fmt.Fmt_stringer.Stringer = __type__ == null ? (null : go._internal.fmt.Fmt_stringer.Stringer) : __type__.__underlying__() == null ? (null : go._internal.fmt.Fmt_stringer.Stringer) : __type__ == null ? (null : go._internal.fmt.Fmt_stringer.Stringer) : __type__.__underlying__().value;
                                _handled = true;
                                {
                                    var _a0 = (@:checkr _p ?? throw "null pointer dereference")._arg;
                                    var _a1 = _verb;
                                    var _a2 = ("String" : go.GoString);
                                    final __f__ = _p._catchPanic;
                                    __deferstack__.unshift({ ran : false, f : () -> __f__(_a0, _a1, _a2?.__copy__()) });
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L673"
                                _p._fmtString((_v.string() : go.GoString)?.__copy__(), _verb);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L674"
                                {
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return _handled;
                                };
                            };
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L678"
            {
                final __ret__:Bool = _handled = false;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return _handled;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return _handled;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _catchPanic( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _arg:go.AnyInterface, _verb:go.GoInt32, _method:go.GoString):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L588"
        {
            var _err = ({
                final r = go.Go.recover_exception;
                go.Go.recover_exception = null;
                r;
            } : go.AnyInterface);
            if (({
                final value = _err;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L592"
                {
                    var _v = (go._internal.reflect.Reflect_valueof.valueOf(_arg)?.__copy__() : go._internal.reflect.Reflect_value.Value);
                    if (((_v.kind() == (22u32 : go._internal.reflect.Reflect_kind.Kind)) && _v.isNil() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L593"
                        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<nil>" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L594"
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L598"
                if ((@:checkr _p ?? throw "null pointer dereference")._panicking) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L600"
                    throw ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.interfaceType(true, []))).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
                var _oldFlags = ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags?.__copy__() : go._internal.fmt.Fmt_t_fmtflags.T_fmtFlags);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L605"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._clearflags();
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L607"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L608"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeRune(_verb);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L609"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(PANIC=" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L610"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(_method?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L611"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((" method: " : go.GoString));
                (@:checkr _p ?? throw "null pointer dereference")._panicking = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L613"
                _p._printArg(_err, (118 : go.GoInt32));
                (@:checkr _p ?? throw "null pointer dereference")._panicking = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L615"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((41 : go.GoUInt8));
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags = _oldFlags?.__copy__();
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmtPointer( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _value:go._internal.reflect.Reflect_value.Value, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _u:go.GoUIntptr = new go.GoUIntptr(0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L551"
        {
            final __value__ = _value.kind();
            if (__value__ == ((18u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((19u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((21u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((22u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((26u32 : go._internal.reflect.Reflect_kind.Kind))) {
                _u = _value.pointer();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L555"
                _p._badVerb(_verb);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L556"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L559"
        {
            final __value__ = _verb;
            if (__value__ == ((118 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L561"
                if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L562"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((40 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L563"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_value.type().string() : go.GoString)?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L564"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((")(" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L565"
                    if (_u == ((new go.GoUIntptr(0) : go.GoUIntptr))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L566"
                        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("nil" : go.GoString));
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L568"
                        _p._fmt0x64((_u : go.GoUInt64), true);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L570"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((41 : go.GoUInt8));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L572"
                    if (_u == ((new go.GoUIntptr(0) : go.GoUIntptr))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L573"
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._padString(("<nil>" : go.GoString));
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L575"
                        _p._fmt0x64((_u : go.GoUInt64), !(@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp);
                    };
                };
            } else if (__value__ == ((112 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L579"
                _p._fmt0x64((_u : go.GoUInt64), !(@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp);
            } else if (__value__ == ((98 : go.GoInt32)) || __value__ == ((111 : go.GoInt32)) || __value__ == ((100 : go.GoInt32)) || __value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L581"
                _p._fmtInteger((_u : go.GoUInt64), false, _verb);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L583"
                _p._badVerb(_verb);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmtBytes( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go.Slice<go.GoUInt8>, _verb:go.GoInt32, _typeString:go.GoString):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L510"
        {
            final __value__ = _verb;
            if (__value__ == ((118 : go.GoInt32)) || __value__ == ((100 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L512"
                if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L513"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(_typeString?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L514"
                    if (_v == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L515"
                        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("(nil)" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L516"
                        return;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L518"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((123 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L519"
                    if (_v != null) for (_i => _c in _v) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L520"
                        if ((_i > (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L521"
                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((", " : go.GoString));
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L523"
                        _p._fmt0x64((_c : go.GoUInt64), true);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L525"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((125 : go.GoUInt8));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L527"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((91 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L528"
                    if (_v != null) for (_i => _c in _v) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L529"
                        if ((_i > (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L530"
                            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((32 : go.GoUInt8));
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L532"
                        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger((_c : go.GoUInt64), (10 : go.GoInt), false, _verb, ("0123456789abcdefx" : go.GoString));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L534"
                    (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((93 : go.GoUInt8));
                };
            } else if (__value__ == ((115 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L537"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtBs(_v);
            } else if (__value__ == ((120 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L539"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtBx(_v, ("0123456789abcdefx" : go.GoString));
            } else if (__value__ == ((88 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L541"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtBx(_v, ("0123456789ABCDEFX" : go.GoString));
            } else if (__value__ == ((113 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L543"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtQ((_v : go.GoString)?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L545"
                _p._printValue(go._internal.reflect.Reflect_valueof.valueOf(new go.AnyInterface(_v, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))))?.__copy__(), _verb, (0 : go.GoInt));
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmtString( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go.GoString, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L489"
        {
            final __value__ = _verb;
            if (__value__ == ((118 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L491"
                if ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L492"
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtQ(_v?.__copy__());
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L494"
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtS(_v?.__copy__());
                };
            } else if (__value__ == ((115 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L497"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtS(_v?.__copy__());
            } else if (__value__ == ((120 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L499"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtSx(_v?.__copy__(), ("0123456789abcdefx" : go.GoString));
            } else if (__value__ == ((88 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L501"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtSx(_v?.__copy__(), ("0123456789ABCDEFX" : go.GoString));
            } else if (__value__ == ((113 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L503"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtQ(_v?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L505"
                _p._badVerb(_verb);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmtComplex( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go.GoComplex128, _size:go.GoInt, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L473"
        {
            final __value__ = _verb;
            if (__value__ == ((118 : go.GoInt32)) || __value__ == ((98 : go.GoInt32)) || __value__ == ((103 : go.GoInt32)) || __value__ == ((71 : go.GoInt32)) || __value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32)) || __value__ == ((102 : go.GoInt32)) || __value__ == ((70 : go.GoInt32)) || __value__ == ((101 : go.GoInt32)) || __value__ == ((69 : go.GoInt32))) {
                var _oldPlus = ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L476"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((40 : go.GoUInt8));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L477"
                _p._fmtFloat((_v : go.GoComplex128).real, (_size / (2 : go.GoInt) : go.GoInt), _verb);
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L480"
                _p._fmtFloat((_v : go.GoComplex128).imag, (_size / (2 : go.GoInt) : go.GoInt), _verb);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L481"
                (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("i)" : go.GoString));
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus = _oldPlus;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L484"
                _p._badVerb(_verb);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmtFloat( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go.GoFloat64, _size:go.GoInt, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L453"
        {
            final __value__ = _verb;
            if (__value__ == ((118 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L455"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFloat(_v, _size, (103 : go.GoInt32), (-1 : go.GoInt));
            } else if (__value__ == ((98 : go.GoInt32)) || __value__ == ((103 : go.GoInt32)) || __value__ == ((71 : go.GoInt32)) || __value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L457"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFloat(_v, _size, _verb, (-1 : go.GoInt));
            } else if (__value__ == ((102 : go.GoInt32)) || __value__ == ((101 : go.GoInt32)) || __value__ == ((69 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L459"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFloat(_v, _size, _verb, (6 : go.GoInt));
            } else if (__value__ == ((70 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L461"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFloat(_v, _size, (102 : go.GoInt32), (6 : go.GoInt));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L463"
                _p._badVerb(_verb);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmtInteger( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go.GoUInt64, _isSigned:Bool, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L422"
        {
            final __value__ = _verb;
            if (__value__ == ((118 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L424"
                if (((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV && !_isSigned : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L425"
                    _p._fmt0x64(_v, true);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L427"
                    (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (10 : go.GoInt), _isSigned, _verb, ("0123456789abcdefx" : go.GoString));
                };
            } else if (__value__ == ((100 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L430"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (10 : go.GoInt), _isSigned, _verb, ("0123456789abcdefx" : go.GoString));
            } else if (__value__ == ((98 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L432"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (2 : go.GoInt), _isSigned, _verb, ("0123456789abcdefx" : go.GoString));
            } else if (__value__ == ((111 : go.GoInt32)) || __value__ == ((79 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L434"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (8 : go.GoInt), _isSigned, _verb, ("0123456789abcdefx" : go.GoString));
            } else if (__value__ == ((120 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L436"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (16 : go.GoInt), _isSigned, _verb, ("0123456789abcdefx" : go.GoString));
            } else if (__value__ == ((88 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L438"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (16 : go.GoInt), _isSigned, _verb, ("0123456789ABCDEFX" : go.GoString));
            } else if (__value__ == ((99 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L440"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtC(_v);
            } else if (__value__ == ((113 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L442"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtQc(_v);
            } else if (__value__ == ((85 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L444"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtUnicode(_v);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L446"
                _p._badVerb(_verb);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _fmt0x64( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go.GoUInt64, _leading0x:Bool):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _sharp = ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp : Bool);
        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp = _leading0x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L416"
        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtInteger(_v, (16 : go.GoInt), false, (118 : go.GoInt32), ("0123456789abcdefx" : go.GoString));
        (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp = _sharp;
    }
    @:keep
    @:tdfield
    static public function _fmtBool( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:Bool, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L403"
        {
            final __value__ = _verb;
            if (__value__ == ((116 : go.GoInt32)) || __value__ == ((118 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L405"
                (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtBoolean(_v);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L407"
                _p._badVerb(_verb);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _badVerb( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _verb:go.GoInt32):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        (@:checkr _p ?? throw "null pointer dereference")._erroring = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L383"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("%!" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L384"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeRune(_verb);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L385"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((40 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L386"
        if (({
            final value = (@:checkr _p ?? throw "null pointer dereference")._arg;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L388"
            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((go._internal.reflect.Reflect_typeof.typeOf((@:checkr _p ?? throw "null pointer dereference")._arg).string() : go.GoString)?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L389"
            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((61 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L390"
            _p._printArg((@:checkr _p ?? throw "null pointer dereference")._arg, (118 : go.GoInt32));
        } else if ((@:checkr _p ?? throw "null pointer dereference")._value.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L392"
            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(((@:checkr _p ?? throw "null pointer dereference")._value.type().string() : go.GoString)?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L393"
            (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((61 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L394"
            _p._printValue((@:checkr _p ?? throw "null pointer dereference")._value?.__copy__(), (118 : go.GoInt32), (0 : go.GoInt));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L396"
            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<nil>" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L398"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((41 : go.GoUInt8));
        (@:checkr _p ?? throw "null pointer dereference")._erroring = false;
    }
    @:keep
    @:tdfield
    static public function _unknownType( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _v:go._internal.reflect.Reflect_value.Value):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L372"
        if (!_v.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L373"
            (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(("<nil>" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L374"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L376"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((63 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L377"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString((_v.type().string() : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L378"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeByte((63 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function writeString( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _ret = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L214"
        (@:checkr _p ?? throw "null pointer dereference")._buf._writeString(_s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L215"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_s.length), _1 : (null : go.Error) };
            _ret = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function write( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _ret = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L207"
        (@:checkr _p ?? throw "null pointer dereference")._buf._write(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L208"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_b.length), _1 : (null : go.Error) };
            _ret = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function flag( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>, _b:go.GoInt):Bool {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L189"
        {
            final __value__ = _b;
            if (__value__ == ((45 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L191"
                return (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._minus;
            } else if (__value__ == ((43 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L193"
                return ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plus || (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._plusV : Bool);
            } else if (__value__ == ((35 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L195"
                return ((@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharp || (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._sharpV : Bool);
            } else if (__value__ == ((32 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L197"
                return (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._space;
            } else if (__value__ == ((48 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L199"
                return (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._zero;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L201"
        return false;
    }
    @:keep
    @:tdfield
    static public function precision( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _prec = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L186"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (@:checkr _p ?? throw "null pointer dereference")._fmt._prec, _1 : (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._precPresent };
            _prec = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function width( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        var _wid = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L184"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (@:checkr _p ?? throw "null pointer dereference")._fmt._wid, _1 : (@:checkr _p ?? throw "null pointer dereference")._fmt._fmtFlags._widPresent };
            _wid = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _free( _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>):Void {
        @:recv var _p:go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L169"
        if (((@:checkr _p ?? throw "null pointer dereference")._buf.capacity > (65536 : go.GoInt) : Bool)) {
            (@:checkr _p ?? throw "null pointer dereference")._buf = null;
        } else {
            (@:checkr _p ?? throw "null pointer dereference")._buf = ((@:checkr _p ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L174"
        if (((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs.capacity > (8 : go.GoInt) : Bool)) {
            (@:checkr _p ?? throw "null pointer dereference")._wrappedErrs = (null : go.Slice<go.GoInt>);
        };
        (@:checkr _p ?? throw "null pointer dereference")._arg = (null : go.AnyInterface);
        (@:checkr _p ?? throw "null pointer dereference")._value = (new go._internal.reflect.Reflect_value.Value() : go._internal.reflect.Reflect_value.Value);
        (@:checkr _p ?? throw "null pointer dereference")._wrappedErrs = ((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L181"
        go._internal.fmt.Fmt__ppfree._ppFree.put(new go.AnyInterface(go.Go.asInterface(_p, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ppdott_pp.__type__godot_internaldotfmtdotFmt_t_ppdotT_pp), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ppdott_pp.__type__godot_internaldotfmtdotFmt_t_ppdotT_pp }))));
    }
}
