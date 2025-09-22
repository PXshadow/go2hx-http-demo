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
@:keep @:allow(go._internal.fmt.Fmt.T_ss_asInterface) class T_ss_static_extension {
    @:keep
    @:tdfield
    static public function _doScanf( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _format:go.GoString, _a:go.Slice<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _numProcessed = (0 : go.GoInt), _err = (null : go.Error);
        try {
            {
                var _a0 = (go.Go.setRef(_err, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>);
                final __f__ = go._internal.fmt.Fmt__errorhandler._errorHandler;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            var _end = ((_format.length) - (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1185"
            {
                var _i = (0 : go.GoInt);
                while ((_i <= _end : Bool)) {
                    var _w = (_s._advance((_format.__slice__(_i) : go.GoString)?.__copy__()) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1187"
                    if ((_w > (0 : go.GoInt) : Bool)) {
                        _i = (_i + (_w) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1189"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1192"
                    if (_format[(_i : go.GoInt)] != ((37 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1194"
                        if ((_w < (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1195"
                            _s._errorString(("input does not match format" : go.GoString));
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1198"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1200"
                    _i++;
                    var _widPresent:Bool = false;
                    {
                        var __tmp__ = go._internal.fmt.Fmt__parsenum._parsenum(_format?.__copy__(), _i, _end);
                        (@:checkr _s ?? throw "null pointer dereference")._ssave._maxWid = @:tmpset0 __tmp__._0;
                        _widPresent = @:tmpset0 __tmp__._1;
                        _i = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1205"
                    if (!_widPresent) {
                        (@:checkr _s ?? throw "null pointer dereference")._ssave._maxWid = (1073741824 : go.GoInt);
                    };
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_format.__slice__(_i) : go.GoString)?.__copy__()), _c:go.GoInt32 = __tmp__._0, _w:go.GoInt = __tmp__._1;
                    _i = (_i + (_w) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1212"
                    if (_c != ((99 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1213"
                        _s.skipSpace();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1215"
                    if (_c == ((37 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1216"
                        _s._scanPercent();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1217"
                        continue;
                    };
                    (@:checkr _s ?? throw "null pointer dereference")._ssave._argLimit = (@:checkr _s ?? throw "null pointer dereference")._ssave._limit;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1220"
                    {
                        var _f = ((@:checkr _s ?? throw "null pointer dereference")._count + (@:checkr _s ?? throw "null pointer dereference")._ssave._maxWid : go.GoInt);
                        if ((_f < (@:checkr _s ?? throw "null pointer dereference")._ssave._argLimit : Bool)) {
                            (@:checkr _s ?? throw "null pointer dereference")._ssave._argLimit = _f;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1224"
                    if ((_numProcessed >= (_a.length) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1225"
                        _s._errorString(((("too few operands for format \'%" : go.GoString) + (_format.__slice__((_i - _w : go.GoInt)) : go.GoString)?.__copy__() : go.GoString) + ("\'" : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1226"
                        break;
                    };
                    var _arg = (_a[(_numProcessed : go.GoInt)] : go.AnyInterface);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1230"
                    _s._scanOne(_c, _arg);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1231"
                    _numProcessed++;
                    (@:checkr _s ?? throw "null pointer dereference")._ssave._argLimit = (@:checkr _s ?? throw "null pointer dereference")._ssave._limit;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1234"
            if ((_numProcessed < (_a.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1235"
                _s._errorString(("too many operands" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1237"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return { _0 : _numProcessed, _1 : _err };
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
                return { _0 : _numProcessed, _1 : _err };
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
                return { _0 : _numProcessed, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _advance( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _format:go.GoString):go.GoInt {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1101"
        while ((_i < (_format.length) : Bool)) {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_format.__slice__(_i) : go.GoString)?.__copy__()), _fmtc:go.GoInt32 = __tmp__._0, _w:go.GoInt = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1110"
            if (go._internal.fmt.Fmt__isspace._isSpace(_fmtc)) {
                var _newlines = (0 : go.GoInt);
                var _trailingSpace = (false : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1113"
                while ((go._internal.fmt.Fmt__isspace._isSpace(_fmtc) && (_i < (_format.length) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1114"
                    if (_fmtc == ((10 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1115"
                        _newlines++;
                        _trailingSpace = false;
                    } else {
                        _trailingSpace = true;
                    };
                    _i = (_i + (_w) : go.GoInt);
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_format.__slice__(_i) : go.GoString)?.__copy__());
                        _fmtc = @:tmpset0 __tmp__._0;
                        _w = @:tmpset0 __tmp__._1;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1123"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < _newlines : Bool)) {
                        var _inputc = (_s._getRune() : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1125"
                        while ((go._internal.fmt.Fmt__isspace._isSpace(_inputc) && (_inputc != (10 : go.GoInt32)) : Bool)) {
                            _inputc = _s._getRune();
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1128"
                        if (((_inputc != (10 : go.GoInt32)) && (_inputc != (-1 : go.GoInt32)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1129"
                            _s._errorString(("newline in format does not match input" : go.GoString));
                        };
                        _j++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1132"
                if (_trailingSpace) {
                    var _inputc = (_s._getRune() : go.GoInt32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1134"
                    if (_newlines == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1137"
                        if ((!go._internal.fmt.Fmt__isspace._isSpace(_inputc) && (_inputc != (-1 : go.GoInt32)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1138"
                            _s._errorString(("expected space in input to match format" : go.GoString));
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1140"
                        if (_inputc == ((10 : go.GoInt32))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1141"
                            _s._errorString(("newline in input does not match format" : go.GoString));
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1144"
                    while ((go._internal.fmt.Fmt__isspace._isSpace(_inputc) && (_inputc != (10 : go.GoInt32)) : Bool)) {
                        _inputc = _s._getRune();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1147"
                    if (_inputc != ((-1 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1148"
                        _s.unreadRune();
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1151"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1155"
            if (_fmtc == ((37 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1157"
                if ((_i + _w : go.GoInt) == ((_format.length))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1158"
                    _s._errorString(("missing verb: % at end of format string" : go.GoString));
                };
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_format.__slice__((_i + _w : go.GoInt)) : go.GoString)?.__copy__()), _nextc:go.GoInt32 = __tmp__._0, __0:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1162"
                if (_nextc != ((37 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1163"
                    return _i;
                };
                _i = (_i + (_w) : go.GoInt);
            };
            var _inputc = (_s._mustReadRune() : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1170"
            if (_fmtc != (_inputc)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1171"
                _s.unreadRune();
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1172"
                return _i = (-1 : go.GoInt);
            };
            _i = (_i + (_w) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1176"
        return _i;
    }
    @:keep
    @:tdfield
    static public function _doScan( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _a:go.Slice<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _numProcessed = (0 : go.GoInt), _err = (null : go.Error);
        try {
            {
                var _a0 = (go.Go.setRef(_err, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>);
                final __f__ = go._internal.fmt.Fmt__errorhandler._errorHandler;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1072"
            if (_a != null) for (__0 => _arg in _a) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1073"
                _s._scanOne((118 : go.GoInt32), _arg);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1074"
                _numProcessed++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1077"
            if ((@:checkr _s ?? throw "null pointer dereference")._ssave._nlIsEnd) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1078"
                while (true) {
                    var _r = (_s._getRune() : go.GoInt32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1080"
                    if (((_r == (10 : go.GoInt32)) || (_r == (-1 : go.GoInt32)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1081"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1083"
                    if (!go._internal.fmt.Fmt__isspace._isSpace(_r)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1084"
                        _s._errorString(("expected newline" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1085"
                        break;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1089"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return { _0 : _numProcessed, _1 : _err };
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
                return { _0 : _numProcessed, _1 : _err };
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
                return { _0 : _numProcessed, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _scanOne( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32, _arg:go.AnyInterface):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        (@:checkr _s ?? throw "null pointer dereference")._buf = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L957"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_arg, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_scannerdotscanner.__type__godot_internaldotfmtdotFmt_scannerdotScanner) : go._internal.fmt.Fmt_scanner.Scanner), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.fmt.Fmt_scanner.Scanner), _1 : false };
            }, _v = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                _err = _v.scan(go.Go.asInterface(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ssdott_ss.__type__godot_internaldotfmtdotFmt_t_ssdotT_ss })), _verb);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L959"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L960"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L963"
                    _s._error(_err);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L965"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L968"
        {
            final __type__ = _arg;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }))) {
                var _v:go.Pointer<Bool> = __type__ == null ? (null : go.Pointer<Bool>) : __type__.__underlying__() == null ? (null : go.Pointer<Bool>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<Bool>) : __type__.__underlying__().value);
                _v.value = _s._scanBool(_verb);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(complex64_kind) }))) {
                var _v:go.Pointer<go.GoComplex64> = __type__ == null ? (null : go.Pointer<go.GoComplex64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoComplex64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoComplex64>) : __type__.__underlying__().value);
                _v.value = (_s._scanComplex(_verb, (64 : go.GoInt)) : go.GoComplex64);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(complex128_kind) }))) {
                var _v:go.Pointer<go.GoComplex128> = __type__ == null ? (null : go.Pointer<go.GoComplex128>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoComplex128>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoComplex128>) : __type__.__underlying__().value);
                _v.value = _s._scanComplex(_verb, (128 : go.GoInt));
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))) {
                var _v:go.Pointer<go.GoInt> = __type__ == null ? (null : go.Pointer<go.GoInt>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt>) : __type__.__underlying__().value);
                _v.value = (_s._scanInt(_verb, (32 : go.GoInt)) : go.GoInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int8_kind) }))) {
                var _v:go.Pointer<go.GoInt8> = __type__ == null ? (null : go.Pointer<go.GoInt8>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt8>) : __type__.__underlying__().value);
                _v.value = (_s._scanInt(_verb, (8 : go.GoInt)) : go.GoInt8);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int16_kind) }))) {
                var _v:go.Pointer<go.GoInt16> = __type__ == null ? (null : go.Pointer<go.GoInt16>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt16>) : __type__.__underlying__().value);
                _v.value = (_s._scanInt(_verb, (16 : go.GoInt)) : go.GoInt16);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }))) {
                var _v:go.Pointer<go.GoInt32> = __type__ == null ? (null : go.Pointer<go.GoInt32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt32>) : __type__.__underlying__().value);
                _v.value = (_s._scanInt(_verb, (32 : go.GoInt)) : go.GoInt32);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }))) {
                var _v:go.Pointer<go.GoInt64> = __type__ == null ? (null : go.Pointer<go.GoInt64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoInt64>) : __type__.__underlying__().value);
                _v.value = _s._scanInt(_verb, (64 : go.GoInt));
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }))) {
                var _v:go.Pointer<go.GoUInt> = __type__ == null ? (null : go.Pointer<go.GoUInt>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt>) : __type__.__underlying__().value);
                _v.value = (_s._scanUint(_verb, (32 : go.GoInt)) : go.GoUInt);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))) {
                var _v:go.Pointer<go.GoUInt8> = __type__ == null ? (null : go.Pointer<go.GoUInt8>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt8>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt8>) : __type__.__underlying__().value);
                _v.value = (_s._scanUint(_verb, (8 : go.GoInt)) : go.GoUInt8);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }))) {
                var _v:go.Pointer<go.GoUInt16> = __type__ == null ? (null : go.Pointer<go.GoUInt16>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt16>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt16>) : __type__.__underlying__().value);
                _v.value = (_s._scanUint(_verb, (16 : go.GoInt)) : go.GoUInt16);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }))) {
                var _v:go.Pointer<go.GoUInt32> = __type__ == null ? (null : go.Pointer<go.GoUInt32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt32>) : __type__.__underlying__().value);
                _v.value = (_s._scanUint(_verb, (32 : go.GoInt)) : go.GoUInt32);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }))) {
                var _v:go.Pointer<go.GoUInt64> = __type__ == null ? (null : go.Pointer<go.GoUInt64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUInt64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUInt64>) : __type__.__underlying__().value);
                _v.value = _s._scanUint(_verb, (64 : go.GoInt));
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }))) {
                var _v:go.Pointer<go.GoUIntptr> = __type__ == null ? (null : go.Pointer<go.GoUIntptr>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoUIntptr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoUIntptr>) : __type__.__underlying__().value);
                _v.value = (new go.GoUIntptr(_s._scanUint(_verb, (32 : go.GoInt))) : go.GoUIntptr);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float32_kind) }))) {
                var _v:go.Pointer<go.GoFloat32> = __type__ == null ? (null : go.Pointer<go.GoFloat32>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoFloat32>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoFloat32>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1000"
                if (_s._okVerb(_verb, ("beEfFgGv" : go.GoString), ("float32" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1001"
                    _s.skipSpace();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1002"
                    _s._notEOF();
                    _v.value = (_s._convertFloat(_s._floatToken()?.__copy__(), (32 : go.GoInt)) : go.GoFloat32);
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }))) {
                var _v:go.Pointer<go.GoFloat64> = __type__ == null ? (null : go.Pointer<go.GoFloat64>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoFloat64>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoFloat64>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1006"
                if (_s._okVerb(_verb, ("beEfFgGv" : go.GoString), ("float64" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1007"
                    _s.skipSpace();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1008"
                    _s._notEOF();
                    _v.value = _s._convertFloat(_s._floatToken()?.__copy__(), (64 : go.GoInt));
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))) {
                var _v:go.Pointer<go.GoString> = __type__ == null ? (null : go.Pointer<go.GoString>) : __type__.__underlying__() == null ? (null : go.Pointer<go.GoString>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.GoString>) : __type__.__underlying__().value);
                _v.value = _s._convertString(_verb)?.__copy__();
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }))) {
                var _v:go.Ref<go.Slice<go.GoUInt8>> = __type__ == null ? (null : go.Ref<go.Slice<go.GoUInt8>>) : __type__.__underlying__() == null ? (null : go.Ref<go.Slice<go.GoUInt8>>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go.Slice<go.GoUInt8>>) : __type__.__underlying__().value);
                @:_1 (_v : go.Slice<go.GoUInt8>).__setData__((_s._convertString(_verb) : go.Slice<go.GoUInt8>));
            } else {
                var _v:go.AnyInterface = __type__?.__underlying__();
                var _val = (go._internal.reflect.Reflect_valueof.valueOf(_v)?.__copy__() : go._internal.reflect.Reflect_value.Value);
                var _ptr = (_val?.__copy__() : go._internal.reflect.Reflect_value.Value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1020"
                if (_ptr.kind() != ((22u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1021"
                    _s._errorString((("type not a pointer: " : go.GoString) + (_val.type().string() : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1022"
                    return;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1024"
                {
                    var _v = (_ptr.elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
                    {
                        final __value__ = _v.kind();
                        if (__value__ == ((1u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1026"
                            _v.setBool(_s._scanBool(_verb));
                        } else if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1028"
                            _v.setInt(_s._scanInt(_verb, _v.type().bits()));
                        } else if (__value__ == ((7u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((12u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1030"
                            _v.setUint(_s._scanUint(_verb, _v.type().bits()));
                        } else if (__value__ == ((24u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1032"
                            _v.setString(_s._convertString(_verb)?.__copy__());
                        } else if (__value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            var _typ = (_v.type() : go._internal.reflect.Reflect_type_.Type_);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1036"
                            if (_typ.elem().kind() != ((8u32 : go._internal.reflect.Reflect_kind.Kind))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1037"
                                _s._errorString((("can\'t scan type: " : go.GoString) + (_val.type().string() : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                            };
                            var _str = (_s._convertString(_verb)?.__copy__() : go.GoString);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1040"
                            _v.set(go._internal.reflect.Reflect_makeslice.makeSlice(_typ, (_str.length), (_str.length))?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1041"
                            {
                                var _i = (0 : go.GoInt);
                                while ((_i < (_str.length) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1042"
                                    _v.index(_i).setUint((_str[(_i : go.GoInt)] : go.GoUInt64));
                                    _i++;
                                };
                            };
                        } else if (__value__ == ((13u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((14u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1045"
                            _s.skipSpace();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1046"
                            _s._notEOF();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1047"
                            _v.setFloat(_s._convertFloat(_s._floatToken()?.__copy__(), _v.type().bits()));
                        } else if (__value__ == ((15u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((16u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1049"
                            _v.setComplex(_s._scanComplex(_verb, _v.type().bits()));
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1051"
                            _s._errorString((("can\'t scan type: " : go.GoString) + (_val.type().string() : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                        };
                    };
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _scanPercent( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L945"
        _s.skipSpace();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L946"
        _s._notEOF();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L947"
        if (!_s._accept(("%" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L948"
            _s._errorString(("missing literal %" : go.GoString));
        };
    }
    @:keep
    @:tdfield
    static public function _hexString( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):go.GoString {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L919"
        _s._notEOF();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L920"
        while (true) {
            var __tmp__ = _s._hexByte(), _b:go.GoUInt8 = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L922"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L923"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L925"
            (@:checkr _s ?? throw "null pointer dereference")._buf._writeByte(_b);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L927"
        if (((@:checkr _s ?? throw "null pointer dereference")._buf.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L928"
            _s._errorString(("no hex data for %x string" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L929"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L931"
        return ((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _hexByte( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):{ var _0 : go.GoUInt8; var _1 : Bool; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _b = (0 : go.GoUInt8), _ok = false;
        var _rune1 = (_s._getRune() : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L901"
        if (_rune1 == ((-1 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L902"
            return { _0 : _b, _1 : _ok };
        };
        var __tmp__ = go._internal.fmt.Fmt__hexdigit._hexDigit(_rune1), _value1:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L905"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L906"
            _s.unreadRune();
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L907"
            return { _0 : _b, _1 : _ok };
        };
        var __tmp__ = go._internal.fmt.Fmt__hexdigit._hexDigit(_s._mustReadRune()), _value2:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L910"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L911"
            _s._errorString(("illegal hex digit" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L912"
            return { _0 : _b, _1 : _ok };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L914"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : Bool; } = { _0 : (((_value1 << (4i64 : go.GoUInt64) : go.GoInt) | _value2 : go.GoInt) : go.GoUInt8), _1 : true };
            _b = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _quotedString( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):go.GoString {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L843"
        _s._notEOF();
        var _quote = (_s._getRune() : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L845"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _quote;
                    if (__value__ == ((96 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L848"
                        while (true) {
                            var _r = (_s._mustReadRune() : go.GoInt32);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L850"
                            if (_r == (_quote)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L851"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L853"
                            (@:checkr _s ?? throw "null pointer dereference")._buf._writeRune(_r);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L855"
                        return ((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__();
                        break;
                    } else if (__value__ == ((34 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L858"
                        (@:checkr _s ?? throw "null pointer dereference")._buf._writeByte((34 : go.GoUInt8));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L859"
                        while (true) {
                            var _r = (_s._mustReadRune() : go.GoInt32);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L861"
                            (@:checkr _s ?? throw "null pointer dereference")._buf._writeRune(_r);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L862"
                            if (_r == ((92 : go.GoInt32))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L866"
                                (@:checkr _s ?? throw "null pointer dereference")._buf._writeRune(_s._mustReadRune());
                            } else if (_r == ((34 : go.GoInt32))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L868"
                                break;
                            };
                        };
                        var __tmp__ = go._internal.strconv.Strconv_unquote.unquote(((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__()), _result:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L872"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L873"
                            _s._error(_err);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L875"
                        return _result?.__copy__();
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L877"
                        _s._errorString(("expected quoted string" : go.GoString));
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L879"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _convertString( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32):go.GoString {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _str = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L825"
        if (!_s._okVerb(_verb, ("svqxX" : go.GoString), ("string" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L826"
            return _str = (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L828"
        _s.skipSpace();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L829"
        _s._notEOF();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L830"
        {
            final __value__ = _verb;
            if (__value__ == ((113 : go.GoInt32))) {
                _str = _s._quotedString()?.__copy__();
            } else if (__value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32))) {
                _str = _s._hexString()?.__copy__();
            } else {
                _str = (_s._token(true, go._internal.fmt.Fmt__notspace._notSpace) : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L838"
        return _str;
    }
    @:keep
    @:tdfield
    static public function _scanComplex( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32, _n:go.GoInt):go.GoComplex128 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L811"
        if (!_s._okVerb(_verb, ("beEfFgGv" : go.GoString), ("complex" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L812"
            return new go.GoComplex128(0f64, 0f64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L814"
        _s.skipSpace();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L815"
        _s._notEOF();
        var __tmp__ = _s._complexTokens(), _sreal:go.GoString = __tmp__._0, _simag:go.GoString = __tmp__._1;
        var _real = (_s._convertFloat(_sreal?.__copy__(), (_n / (2 : go.GoInt) : go.GoInt)) : go.GoFloat64);
        var _imag = (_s._convertFloat(_simag?.__copy__(), (_n / (2 : go.GoInt) : go.GoInt)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L819"
        return new go.GoComplex128(_real, _imag);
    }
    @:keep
    @:tdfield
    static public function _convertFloat( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _str:go.GoString, _n:go.GoInt):go.GoFloat64 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L778"
        {
            var _p = (go._internal.fmt.Fmt__indexrune._indexRune(_str?.__copy__(), (112 : go.GoInt32)) : go.GoInt);
            if (((_p >= (0 : go.GoInt) : Bool) && !go._internal.fmt.Fmt__hasx._hasX(_str?.__copy__()) : Bool)) {
                var __tmp__ = go._internal.strconv.Strconv_parsefloat.parseFloat((_str.__slice__(0, _p) : go.GoString)?.__copy__(), _n), _f:go.GoFloat64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L782"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L784"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = _err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), _1 : false };
                        }, _e = __tmp__._0, _ok = __tmp__._1;
                        if (_ok) {
                            (@:checkr _e ?? throw "null pointer dereference").num = _str?.__copy__();
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L787"
                    _s._error(_err);
                };
                var __tmp__ = go._internal.strconv.Strconv_atoi.atoi((_str.__slice__((_p + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__()), _m:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L790"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L792"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = _err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), _1 : false };
                        }, _e = __tmp__._0, _ok = __tmp__._1;
                        if (_ok) {
                            (@:checkr _e ?? throw "null pointer dereference").num = _str?.__copy__();
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L795"
                    _s._error(_err);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L797"
                return go._internal.math.Math_ldexp.ldexp(_f, _m);
            };
        };
        var __tmp__ = go._internal.strconv.Strconv_parsefloat.parseFloat(_str?.__copy__(), _n), _f:go.GoFloat64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L800"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L801"
            _s._error(_err);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L803"
        return _f;
    }
    @:keep
    @:tdfield
    static public function _complexTokens( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):{ var _0 : go.GoString; var _1 : go.GoString; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _real = ("" : go.GoString), _imag = ("" : go.GoString);
        var _parens = (_s._accept(("(" : go.GoString)) : Bool);
        _real = _s._floatToken()?.__copy__();
        (@:checkr _s ?? throw "null pointer dereference")._buf = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L749"
        if (!_s._accept(("+-" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L750"
            _s._error(go._internal.fmt.Fmt__errcomplex._errComplex);
        };
        var _imagSign = (((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__() : go.GoString);
        _imag = _s._floatToken()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L755"
        if (!_s._accept(("i" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L756"
            _s._error(go._internal.fmt.Fmt__errcomplex._errComplex);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L758"
        if ((_parens && !_s._accept((")" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L759"
            _s._error(go._internal.fmt.Fmt__errcomplex._errComplex);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L761"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : _real?.__copy__(), _1 : (_imagSign + _imag?.__copy__() : go.GoString)?.__copy__() };
            _real = __tmp__._0;
            _imag = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _floatToken( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):go.GoString {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        (@:checkr _s ?? throw "null pointer dereference")._buf = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L705"
        if (((_s._accept(("nN" : go.GoString)) && _s._accept(("aA" : go.GoString)) : Bool) && _s._accept(("nN" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L706"
            return ((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L709"
        _s._accept(("+-" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L711"
        if (((_s._accept(("iI" : go.GoString)) && _s._accept(("nN" : go.GoString)) : Bool) && _s._accept(("fF" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L712"
            return ((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__();
        };
        var _digits = (("0123456789_" : go.GoString) : go.GoString);
        var _exp = (("eEpP" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L716"
        if ((_s._accept(("0" : go.GoString)) && _s._accept(("xX" : go.GoString)) : Bool)) {
            _digits = ("0123456789aAbBcCdDeEfF_" : go.GoString);
            _exp = ("pP" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L721"
        while (_s._accept(_digits?.__copy__())) {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L724"
        if (_s._accept(("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L726"
            while (_s._accept(_digits?.__copy__())) {};
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L730"
        if (_s._accept(_exp?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L732"
            _s._accept(("+-" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L734"
            while (_s._accept(("0123456789_" : go.GoString))) {};
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L737"
        return ((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _scanUint( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32, _bitSize:go.GoInt):go.GoUInt64 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L672"
        if (_verb == ((99 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L673"
            return (_s._scanRune(_bitSize) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L675"
        _s.skipSpace();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L676"
        _s._notEOF();
        var __tmp__ = _s._getBase(_verb), _base:go.GoInt = __tmp__._0, _digits:go.GoString = __tmp__._1;
        var _haveDigits = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L679"
        if (_verb == ((85 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L680"
            if ((!_s._consume(("U" : go.GoString), false) || !_s._consume(("+" : go.GoString), false) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L681"
                _s._errorString(("bad unicode format " : go.GoString));
            };
        } else if (_verb == ((118 : go.GoInt32))) {
            {
                var __tmp__ = _s._scanBasePrefix();
                _base = @:tmpset0 __tmp__._0;
                _digits = @:tmpset0 __tmp__._1?.__copy__();
                _haveDigits = @:tmpset0 __tmp__._2;
            };
        };
        var _tok = (_s._scanNumber(_digits?.__copy__(), _haveDigits)?.__copy__() : go.GoString);
        var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint(_tok?.__copy__(), _base, (64 : go.GoInt)), _i:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L688"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L689"
            _s._error(_err);
        };
        var _n = (_bitSize : go.GoUInt);
        var _x = (((_i << (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoUInt64)) >> (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L693"
        if (_x != (_i)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L694"
            _s._errorString((("unsigned integer overflow on token " : go.GoString) + _tok?.__copy__() : go.GoString)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L696"
        return _i;
    }
    @:keep
    @:tdfield
    static public function _scanInt( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32, _bitSize:go.GoInt):go.GoInt64 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L639"
        if (_verb == ((99 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L640"
            return _s._scanRune(_bitSize);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L642"
        _s.skipSpace();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L643"
        _s._notEOF();
        var __tmp__ = _s._getBase(_verb), _base:go.GoInt = __tmp__._0, _digits:go.GoString = __tmp__._1;
        var _haveDigits = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L646"
        if (_verb == ((85 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L647"
            if ((!_s._consume(("U" : go.GoString), false) || !_s._consume(("+" : go.GoString), false) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L648"
                _s._errorString(("bad unicode format " : go.GoString));
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L651"
            _s._accept(("+-" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L652"
            if (_verb == ((118 : go.GoInt32))) {
                {
                    var __tmp__ = _s._scanBasePrefix();
                    _base = @:tmpset0 __tmp__._0;
                    _digits = @:tmpset0 __tmp__._1?.__copy__();
                    _haveDigits = @:tmpset0 __tmp__._2;
                };
            };
        };
        var _tok = (_s._scanNumber(_digits?.__copy__(), _haveDigits)?.__copy__() : go.GoString);
        var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_tok?.__copy__(), _base, (64 : go.GoInt)), _i:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L658"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L659"
            _s._error(_err);
        };
        var _n = (_bitSize : go.GoUInt);
        var _x = (((_i << (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoInt64)) >> (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L663"
        if (_x != (_i)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L664"
            _s._errorString((("integer overflow on token " : go.GoString) + _tok?.__copy__() : go.GoString)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L666"
        return _i;
    }
    @:keep
    @:tdfield
    static public function _scanBasePrefix( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _base = (0 : go.GoInt), _digits = ("" : go.GoString), _zeroFound = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L616"
        if (!_s._peek(("0" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L617"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : ("0123456789_" : go.GoString), _2 : false };
                _base = __tmp__._0;
                _digits = __tmp__._1;
                _zeroFound = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L619"
        _s._accept(("0" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L621"
        if (_s._peek(("bB" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L623"
            _s._consume(("bB" : go.GoString), true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L624"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : ("01_" : go.GoString), _2 : true };
                _base = __tmp__._0;
                _digits = __tmp__._1;
                _zeroFound = __tmp__._2;
                __tmp__;
            };
        } else if (_s._peek(("oO" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L626"
            _s._consume(("oO" : go.GoString), true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L627"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : ("01234567_" : go.GoString), _2 : true };
                _base = __tmp__._0;
                _digits = __tmp__._1;
                _zeroFound = __tmp__._2;
                __tmp__;
            };
        } else if (_s._peek(("xX" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L629"
            _s._consume(("xX" : go.GoString), true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L630"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : ("0123456789aAbBcCdDeEfF_" : go.GoString), _2 : true };
                _base = __tmp__._0;
                _digits = __tmp__._1;
                _zeroFound = __tmp__._2;
                __tmp__;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L632"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : ("01234567_" : go.GoString), _2 : true };
                _base = __tmp__._0;
                _digits = __tmp__._1;
                _zeroFound = __tmp__._2;
                __tmp__;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _scanRune( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _bitSize:go.GoInt):go.GoInt64 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L602"
        _s._notEOF();
        var _r = (_s._getRune() : go.GoInt32);
        var _n = (_bitSize : go.GoUInt);
        var _x = ((((_r : go.GoInt64) << (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoInt64)) >> (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L606"
        if (_x != ((_r : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L607"
            _s._errorString((("overflow on character value " : go.GoString) + (_r : go.GoString)?.__copy__() : go.GoString)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L609"
        return (_r : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _scanNumber( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _digits:go.GoString, _haveDigits:Bool):go.GoString {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L589"
        if (!_haveDigits) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L590"
            _s._notEOF();
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L591"
            if (!_s._accept(_digits?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L592"
                _s._errorString(("expected integer" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L595"
        while (_s._accept(_digits?.__copy__())) {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L597"
        return ((@:checkr _s ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _getBase( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.GoString; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _base = (0 : go.GoInt), _digits = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L570"
        _s._okVerb(_verb, ("bdoUxXv" : go.GoString), ("integer" : go.GoString));
        _base = (10 : go.GoInt);
        _digits = ("0123456789" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L573"
        {
            final __value__ = _verb;
            if (__value__ == ((98 : go.GoInt32))) {
                _base = (2 : go.GoInt);
                _digits = ("01" : go.GoString);
            } else if (__value__ == ((111 : go.GoInt32))) {
                _base = (8 : go.GoInt);
                _digits = ("01234567" : go.GoString);
            } else if (__value__ == ((120 : go.GoInt32)) || __value__ == ((88 : go.GoInt32)) || __value__ == ((85 : go.GoInt32))) {
                _base = (16 : go.GoInt);
                _digits = ("0123456789aAbBcCdDeEfF" : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L584"
        return { _0 : _base, _1 : _digits };
    }
    @:keep
    @:tdfield
    static public function _scanBool( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32):Bool {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L532"
        _s.skipSpace();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L533"
        _s._notEOF();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L534"
        if (!_s._okVerb(_verb, ("tv" : go.GoString), ("boolean" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L535"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L538"
        {
            final __value__ = _s._getRune();
            if (__value__ == ((48 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L540"
                return false;
            } else if (__value__ == ((49 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L542"
                return true;
            } else if (__value__ == ((116 : go.GoInt32)) || __value__ == ((84 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L544"
                if ((_s._accept(("rR" : go.GoString)) && ((!_s._accept(("uU" : go.GoString)) || !_s._accept(("eE" : go.GoString)) : Bool)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L545"
                    _s._error(go._internal.fmt.Fmt__errbool._errBool);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L547"
                return true;
            } else if (__value__ == ((102 : go.GoInt32)) || __value__ == ((70 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L549"
                if ((_s._accept(("aA" : go.GoString)) && (((!_s._accept(("lL" : go.GoString)) || !_s._accept(("sS" : go.GoString)) : Bool) || !_s._accept(("eE" : go.GoString)) : Bool)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L550"
                    _s._error(go._internal.fmt.Fmt__errbool._errBool);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L552"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L554"
        return false;
    }
    @:keep
    @:tdfield
    static public function _okVerb( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _verb:go.GoInt32, _okVerbs:go.GoString, _typ:go.GoString):Bool {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L521"
        if (_okVerbs != null) for (__0 => _v in _okVerbs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L522"
            if (_v == (_verb)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L523"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L526"
        _s._errorString((((("bad verb \'%" : go.GoString) + (_verb : go.GoString)?.__copy__() : go.GoString) + ("\' for " : go.GoString)?.__copy__() : go.GoString) + _typ?.__copy__() : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L527"
        return false;
    }
    @:keep
    @:tdfield
    static public function _accept( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _ok:go.GoString):Bool {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L516"
        return _s._consume(_ok?.__copy__(), true);
    }
    @:keep
    @:tdfield
    static public function _notEOF( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L507"
        {
            var _r = (_s._getRune() : go.GoInt32);
            if (_r == ((-1 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L508"
                throw ({
                    final __t__ = go._internal.io.Io_eof.eOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                });
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L510"
        _s.unreadRune();
    }
    @:keep
    @:tdfield
    static public function _peek( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _ok:go.GoString):Bool {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _r = (_s._getRune() : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L499"
        if (_r != ((-1 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L500"
            _s.unreadRune();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L502"
        return (go._internal.fmt.Fmt__indexrune._indexRune(_ok?.__copy__(), _r) >= (0 : go.GoInt) : Bool);
    }
    @:keep
    @:tdfield
    static public function _consume( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _ok:go.GoString, _accept:Bool):Bool {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _r = (_s._getRune() : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L481"
        if (_r == ((-1 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L482"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L484"
        if ((go._internal.fmt.Fmt__indexrune._indexRune(_ok?.__copy__(), _r) >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L485"
            if (_accept) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L486"
                (@:checkr _s ?? throw "null pointer dereference")._buf._writeRune(_r);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L488"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L490"
        if (((_r != (-1 : go.GoInt32)) && _accept : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L491"
            _s.unreadRune();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L493"
        return false;
    }
    @:keep
    @:tdfield
    static public function _token( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _skipSpace:Bool, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L447"
        if (_skipSpace) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L448"
            _s.skipSpace();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L451"
        while (true) {
            var _r = (_s._getRune() : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L453"
            if (_r == ((-1 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L454"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L456"
            if (!_f(_r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L457"
                _s.unreadRune();
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L458"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L460"
            (@:checkr _s ?? throw "null pointer dereference")._buf._writeRune(_r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L462"
        return (@:checkr _s ?? throw "null pointer dereference")._buf;
    }
    @:keep
    @:tdfield
    static public function skipSpace( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L421"
        while (true) {
            var _r = (_s._getRune() : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L423"
            if (_r == ((-1 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L424"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L426"
            if (((_r == (13 : go.GoInt32)) && _s._peek(("\n" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L427"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L429"
            if (_r == ((10 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L430"
                if ((@:checkr _s ?? throw "null pointer dereference")._ssave._nlIsSpace) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L431"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L433"
                _s._errorString(("unexpected newline" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L434"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L436"
            if (!go._internal.fmt.Fmt__isspace._isSpace(_r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L437"
                _s.unreadRune();
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L438"
                break;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _free( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _old:go._internal.fmt.Fmt_t_ssave.T_ssave):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L404"
        if (_old._validSave) {
            (@:checkr _s ?? throw "null pointer dereference")._ssave = _old?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L406"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L409"
        if (((@:checkr _s ?? throw "null pointer dereference")._buf.capacity > (1024 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L410"
            return;
        };
        (@:checkr _s ?? throw "null pointer dereference")._buf = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        (@:checkr _s ?? throw "null pointer dereference")._rs = (null : go._internal.io.Io_runescanner.RuneScanner);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L414"
        go._internal.fmt.Fmt__ssfree._ssFree.put(new go.AnyInterface(go.Go.asInterface(_s, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ssdott_ss.__type__godot_internaldotfmtdotFmt_t_ssdotT_ss), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ssdott_ss.__type__godot_internaldotfmtdotFmt_t_ssdotT_ss }))));
    }
    @:keep
    @:tdfield
    static public function token( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _skipSpace:Bool, _f:go.GoInt32 -> Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _tok = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        try {
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L249"
                        {
                            var _e = ({
                                final r = go.Go.recover_exception;
                                go.Go.recover_exception = null;
                                r;
                            } : go.AnyInterface);
                            if (({
                                final value = _e;
                                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                            })) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L250"
                                {
                                    var __tmp__ = @:castTranslate try {
                                        { _0 : (go.Go.typeAssert(_e, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_scanerrordott_scanerror.__type__godot_internaldotfmtdotFmt_t_scanerrordotT_scanError) : go._internal.fmt.Fmt_t_scanerror.T_scanError), _1 : true };
                                    } catch(__exception__) {
                                        { _0 : ({} : go._internal.fmt.Fmt_t_scanerror.T_scanError), _1 : false };
                                    }, _se = __tmp__._0, _ok = __tmp__._1;
                                    if (_ok) {
                                        _err = _se._err;
                                    } else {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L253"
                                        throw ({
                                            final __t__ = _e;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.interfaceType(true, []))).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        });
                                    };
                                };
                            };
                        };
                    };
                    a();
                }) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L257"
            if (_f == null) {
                _f = go._internal.fmt.Fmt__notspace._notSpace;
            };
            (@:checkr _s ?? throw "null pointer dereference")._buf = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
            _tok = _s._token(_skipSpace, _f);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L262"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return { _0 : _tok, _1 : _err };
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
                return { _0 : _tok, _1 : _err };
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
                return { _0 : _tok, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _errorString( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _err:go.GoString):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L244"
        throw new go.AnyInterface(go.Go.asInterface((new go._internal.fmt.Fmt_t_scanerror.T_scanError(go._internal.errors.Errors_new_.new_(_err?.__copy__())) : go._internal.fmt.Fmt_t_scanerror.T_scanError), _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_scanerrordott_scanerror.__type__godot_internaldotfmtdotFmt_t_scanerrordotT_scanError), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_scanerrordott_scanerror.__type__godot_internaldotfmtdotFmt_t_scanerrordotT_scanError));
    }
    @:keep
    @:tdfield
    static public function _error( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _err:go.Error):Void {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L240"
        throw new go.AnyInterface(go.Go.asInterface((new go._internal.fmt.Fmt_t_scanerror.T_scanError(_err) : go._internal.fmt.Fmt_t_scanerror.T_scanError), _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_scanerrordott_scanerror.__type__godot_internaldotfmtdotFmt_t_scanerrordotT_scanError), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_scanerrordott_scanerror.__type__godot_internaldotfmtdotFmt_t_scanerrordotT_scanError));
    }
    @:keep
    @:tdfield
    static public function unreadRune( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):go.Error {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L233"
        (@:checkr _s ?? throw "null pointer dereference")._rs.unreadRune();
        (@:checkr _s ?? throw "null pointer dereference")._atEOF = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L235"
        (@:checkr _s ?? throw "null pointer dereference")._count--;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L236"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _mustReadRune( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):go.GoInt32 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _r = (0 : go.GoInt32);
        _r = _s._getRune();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L226"
        if (_r == ((-1 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L227"
            _s._error(go._internal.io.Io_errunexpectedeof.errUnexpectedEOF);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L229"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _getRune( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):go.GoInt32 {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _r = (0 : go.GoInt32);
        var __tmp__ = _s.readRune(), _r:go.GoInt32 = __tmp__._0, __0:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L212"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L213"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L214"
                return _r = (-1 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L216"
            _s._error(_err);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L218"
        return _r;
    }
    @:keep
    @:tdfield
    static public function width( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _wid = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L202"
        if ((@:checkr _s ?? throw "null pointer dereference")._ssave._maxWid == ((1073741824 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L203"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (0 : go.GoInt), _1 : false };
                _wid = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L205"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (@:checkr _s ?? throw "null pointer dereference")._ssave._maxWid, _1 : true };
            _wid = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readRune( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _r = (0 : go.GoInt32), _size = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L184"
        if (((@:checkr _s ?? throw "null pointer dereference")._atEOF || ((@:checkr _s ?? throw "null pointer dereference")._count >= (@:checkr _s ?? throw "null pointer dereference")._ssave._argLimit : Bool) : Bool)) {
            _err = go._internal.io.Io_eof.eOF;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L186"
            return { _0 : _r, _1 : _size, _2 : _err };
        };
        {
            var __tmp__ = (@:checkr _s ?? throw "null pointer dereference")._rs.readRune();
            _r = @:tmpset0 __tmp__._0;
            _size = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L190"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L191"
            (@:checkr _s ?? throw "null pointer dereference")._count++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L192"
            if (((@:checkr _s ?? throw "null pointer dereference")._ssave._nlIsEnd && (_r == (10 : go.GoInt32)) : Bool)) {
                (@:checkr _s ?? throw "null pointer dereference")._atEOF = true;
            };
        } else if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            (@:checkr _s ?? throw "null pointer dereference")._atEOF = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L198"
        return { _0 : _r, _1 : _size, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function read( _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = _s;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L180"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("ScanState\'s Read should not be called. Use ReadRune" : go.GoString)) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
