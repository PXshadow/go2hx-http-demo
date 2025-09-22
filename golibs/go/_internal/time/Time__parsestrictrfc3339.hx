package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _parseStrictRFC3339(_b:go.Slice<go.GoUInt8>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        var __tmp__ = (go._internal.time.Time__parserfc3339._parseRFC3339(_b, go._internal.time.Time_local.local) : { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; }), _t:go._internal.time.Time_time.Time = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L157"
        if (!_ok) {
            var __tmp__ = go._internal.time.Time_parse.parse(("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__()), _t:go._internal.time.Time_time.Time = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L159"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L160"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : _err };
            };
            var _num2 = function(_b:go.Slice<go.GoUInt8>):go.GoUInt8 {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L166"
                return (((10 : go.GoUInt8) * ((_b[(0 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8) + ((_b[(1 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L167"
            if (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L171"
                return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
            } else if (_b[(12 : go.GoInt)] == ((58 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L173"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface((go.Go.setRef((new go._internal.time.Time_parseerror.ParseError(("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__(), ("15" : go.GoString), (((_b.__slice__(((("2006-01-02T" : go.GoString) : go.GoString).length)) : go.Slice<go.GoUInt8>).__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.time.Time_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) : go.Ref<go._internal.time.Time_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            } else if (_b[(("2006-01-02T15:04:05" : go.GoString).length : go.GoInt)] == ((44 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L175"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface((go.Go.setRef((new go._internal.time.Time_parseerror.ParseError(("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__(), ("." : go.GoString), ("," : go.GoString), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.time.Time_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) : go.Ref<go._internal.time.Time_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            } else if (_b[((_b.length) - (1 : go.GoInt) : go.GoInt)] != ((90 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L177"
                if ((_num2((_b.__slice__(((_b.length) - ((("07:00" : go.GoString) : go.GoString).length) : go.GoInt)) : go.Slice<go.GoUInt8>)) >= (24 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L179"
                    return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface((go.Go.setRef((new go._internal.time.Time_parseerror.ParseError(("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__(), ("Z07:00" : go.GoString), ((_b.__slice__(((_b.length) - ((("Z07:00" : go.GoString) : go.GoString).length) : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), (": timezone hour out of range" : go.GoString)) : go._internal.time.Time_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) : go.Ref<go._internal.time.Time_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
                } else if ((_num2((_b.__slice__(((_b.length) - ((("00" : go.GoString) : go.GoString).length) : go.GoInt)) : go.Slice<go.GoUInt8>)) >= (60 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L181"
                    return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface((go.Go.setRef((new go._internal.time.Time_parseerror.ParseError(("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__(), ("Z07:00" : go.GoString), ((_b.__slice__(((_b.length) - ((("Z07:00" : go.GoString) : go.GoString).length) : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), (": timezone minute out of range" : go.GoString)) : go._internal.time.Time_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) : go.Ref<go._internal.time.Time_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L184"
                return { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : go.Go.asInterface((go.Go.setRef((new go._internal.time.Time_parseerror.ParseError(("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__(), ("2006-01-02T15:04:05Z07:00" : go.GoString), (_b : go.GoString)?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()) : go._internal.time.Time_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) : go.Ref<go._internal.time.Time_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L187"
        return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
    }
