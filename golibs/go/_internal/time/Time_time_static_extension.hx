package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Time_asInterface) class Time_static_extension {
    @:keep
    @:tdfield
    static public function round( _t:go._internal.time.Time_time.Time, _d:go._internal.time.Time_duration.Duration):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1546"
        _t._stripMono();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1547"
        if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1548"
            return _t?.__copy__();
        };
        var __tmp__ = go._internal.time.Time__div._div(_t?.__copy__(), _d), __1:go.GoInt = __tmp__._0, _r:go._internal.time.Time_duration.Duration = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1551"
        if (go._internal.time.Time__lessthanhalf._lessThanHalf(_r, _d)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1552"
            return _t.add(-_r)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1554"
        return _t.add((_d - _r : go._internal.time.Time_duration.Duration))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function truncate( _t:go._internal.time.Time_time.Time, _d:go._internal.time.Time_duration.Duration):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1529"
        _t._stripMono();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1530"
        if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1531"
            return _t?.__copy__();
        };
        var __tmp__ = go._internal.time.Time__div._div(_t?.__copy__(), _d), __1:go.GoInt = __tmp__._0, _r:go._internal.time.Time_duration.Duration = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1534"
        return _t.add(-_r)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function isDST( _t:go._internal.time.Time_time.Time):Bool {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._loc._lookup(_t.unix()), __1:go.GoString = __tmp__._0, __2:go.GoInt = __tmp__._1, __3:go.GoInt64 = __tmp__._2, __4:go.GoInt64 = __tmp__._3, _isDST:Bool = __tmp__._4;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1424"
        return _isDST;
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _t:go.Ref<go._internal.time.Time_time.Time>, _data:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.time.Time__parsestrictrfc3339._parseStrictRFC3339(_data);
            var x = _t;
            x._wall = @:tmpset0 __tmp__._0?.__copy__()?._wall;
            x._ext = @:tmpset0 __tmp__._0?.__copy__()?._ext;
            x._loc = @:tmpset0 __tmp__._0?.__copy__()?._loc;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1388"
        return _err;
    }
    @:keep
    @:tdfield
    static public function marshalText( _t:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((("2006-01-02T15:04:05.999999999Z07:00" : go.GoString) : go.GoString).length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        var __tmp__ = _t._appendStrictRFC3339(_b), _b:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1377"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1378"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("Time.MarshalText: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1380"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function unmarshalJSON( _t:go.Ref<go._internal.time.Time_time.Time>, _data:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1357"
        if ((_data : go.GoString) == (("null" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1358"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1361"
        if (((((_data.length) < (2 : go.GoInt) : Bool) || _data[(0 : go.GoInt)] != ((34 : go.GoUInt8)) : Bool) || (_data[((_data.length) - (1 : go.GoInt) : go.GoInt)] != (34 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1362"
            return go._internal.errors.Errors_new_.new_(("Time.UnmarshalJSON: input is not a JSON string" : go.GoString));
        };
        _data = (_data.__slice__(((("\"" : go.GoString) : go.GoString).length), ((_data.length) - ((("\"" : go.GoString) : go.GoString).length) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.time.Time__parsestrictrfc3339._parseStrictRFC3339(_data);
            var x = _t;
            x._wall = @:tmpset0 __tmp__._0?.__copy__()?._wall;
            x._ext = @:tmpset0 __tmp__._0?.__copy__()?._ext;
            x._loc = @:tmpset0 __tmp__._0?.__copy__()?._loc;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1367"
        return _err;
    }
    @:keep
    @:tdfield
    static public function marshalJSON( _t:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (37 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = (_b.__append__((34 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        var __tmp__ = _t._appendStrictRFC3339(_b), _b:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        _b = (_b.__append__((34 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1348"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1349"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("Time.MarshalJSON: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1351"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function gobDecode( _t:go.Ref<go._internal.time.Time_time.Time>, _data:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1336"
        return _t.unmarshalBinary(_data);
    }
    @:keep
    @:tdfield
    static public function gobEncode( _t:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1331"
        return _t.marshalBinary();
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _t:go.Ref<go._internal.time.Time_time.Time>, _data:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        var _buf = _data;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1280"
        if ((_buf.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1281"
            return go._internal.errors.Errors_new_.new_(("Time.UnmarshalBinary: no data" : go.GoString));
        };
        var _version = (_buf[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1285"
        if (((_version != (1 : go.GoUInt8)) && (_version != (2 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1286"
            return go._internal.errors.Errors_new_.new_(("Time.UnmarshalBinary: unsupported version" : go.GoString));
        };
        var _wantLen = (15 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1290"
        if (_version == ((2 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1291"
            _wantLen++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1293"
        if ((_buf.length) != (_wantLen)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1294"
            return go._internal.errors.Errors_new_.new_(("Time.UnmarshalBinary: invalid length" : go.GoString));
        };
        _buf = (_buf.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _sec = ((((((((_buf[(7 : go.GoInt)] : go.GoInt64) | ((_buf[(6 : go.GoInt)] : go.GoInt64) << (8i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64) | ((_buf[(5 : go.GoInt)] : go.GoInt64) << (16i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64) | ((_buf[(4 : go.GoInt)] : go.GoInt64) << (24i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64) | ((_buf[(3 : go.GoInt)] : go.GoInt64) << (32i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64) | ((_buf[(2 : go.GoInt)] : go.GoInt64) << (40i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64) | ((_buf[(1 : go.GoInt)] : go.GoInt64) << (48i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64) | ((_buf[(0 : go.GoInt)] : go.GoInt64) << (56i64 : go.GoUInt64) : go.GoInt64) : go.GoInt64);
        _buf = (_buf.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _nsec = ((((_buf[(3 : go.GoInt)] : go.GoInt32) | ((_buf[(2 : go.GoInt)] : go.GoInt32) << (8i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | ((_buf[(1 : go.GoInt)] : go.GoInt32) << (16i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32) | ((_buf[(0 : go.GoInt)] : go.GoInt32) << (24i64 : go.GoUInt64) : go.GoInt32) : go.GoInt32);
        _buf = (_buf.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _offset = ((((_buf[(1 : go.GoInt)] : go.GoInt16) | ((_buf[(0 : go.GoInt)] : go.GoInt16) << (8i64 : go.GoUInt64) : go.GoInt16) : go.GoInt16) : go.GoInt) * (60 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1306"
        if (_version == ((2 : go.GoUInt8))) {
            _offset = (_offset + ((_buf[(2 : go.GoInt)] : go.GoInt)) : go.GoInt);
        };
        {
            var __tmp__ = (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time);
            var x = (_t : go._internal.time.Time_time.Time);
            x._wall = __tmp__?._wall;
            x._ext = __tmp__?._ext;
            x._loc = __tmp__?._loc;
        };
        (@:checkr _t ?? throw "null pointer dereference")._wall = (_nsec : go.GoUInt64);
        (@:checkr _t ?? throw "null pointer dereference")._ext = _sec;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1314"
        if (_offset == ((-60 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1315"
            _t._setLoc((go.Go.setRef(go._internal.time.Time__utcloc._utcLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>));
        } else {
            var __tmp__ = go._internal.time.Time_local.local._lookup(_t._unixSec()), __1:go.GoString = __tmp__._0, _localoff:go.GoInt = __tmp__._1, __2:go.GoInt64 = __tmp__._2, __3:go.GoInt64 = __tmp__._3, __4:Bool = __tmp__._4;
            if (_offset == (_localoff)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1317"
                _t._setLoc(go._internal.time.Time_local.local);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1319"
                _t._setLoc(go._internal.time.Time_fixedzone.fixedZone((go.Go.str() : go.GoString)?.__copy__(), _offset));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1322"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _t:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _offsetMin:go.GoInt16 = (0 : go.GoInt16);
        var _offsetSec:go.GoInt8 = (0 : go.GoInt8);
        var _version = (1 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1235"
        if (_t.location() == (go._internal.time.Time_utc.uTC)) {
            _offsetMin = (-1 : go.GoInt16);
        } else {
            var __tmp__ = _t.zone(), __1:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1239"
            if ((_offset % (60 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                _version = (2 : go.GoUInt8);
                _offsetSec = ((_offset % (60 : go.GoInt) : go.GoInt) : go.GoInt8);
            };
            _offset = (_offset / ((60 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1245"
            if ((((_offset < (-32768 : go.GoInt) : Bool) || _offset == ((-1 : go.GoInt)) : Bool) || (_offset > (32767 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1246"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("Time.MarshalBinary: unexpected zone offset" : go.GoString)) };
            };
            _offsetMin = (_offset : go.GoInt16);
        };
        var _sec = (_t._sec() : go.GoInt64);
        var _nsec = (_t._nsec() : go.GoInt32);
        var _enc = (new go.Slice<go.GoUInt8>(15, 15, ...[
_version,
((_sec >> (56i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
((_sec >> (48i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
((_sec >> (40i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
((_sec >> (32i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
((_sec >> (24i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
((_sec >> (16i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
((_sec >> (8i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt8),
(_sec : go.GoUInt8),
((_nsec >> (24i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8),
((_nsec >> (16i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8),
((_nsec >> (8i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8),
(_nsec : go.GoUInt8),
((_offsetMin >> (8i64 : go.GoUInt64) : go.GoInt16) : go.GoUInt8),
(_offsetMin : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1270"
        if (_version == ((2 : go.GoUInt8))) {
            _enc = (_enc.__append__((_offsetSec : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1274"
        return { _0 : _enc, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function unixNano( _t:go._internal.time.Time_time.Time):go.GoInt64 {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1221"
        return (((_t._unixSec()) * (1000000000i64 : go.GoInt64) : go.GoInt64) + (_t._nsec() : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function unixMicro( _t:go._internal.time.Time_time.Time):go.GoInt64 {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1211"
        return ((_t._unixSec() * (1000000i64 : go.GoInt64) : go.GoInt64) + ((_t._nsec() : go.GoInt64) / (1000i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function unixMilli( _t:go._internal.time.Time_time.Time):go.GoInt64 {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1202"
        return ((_t._unixSec() * (1000i64 : go.GoInt64) : go.GoInt64) + ((_t._nsec() : go.GoInt64) / (1000000i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function unix( _t:go._internal.time.Time_time.Time):go.GoInt64 {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1193"
        return _t._unixSec();
    }
    @:keep
    @:tdfield
    static public function zoneBounds( _t:go._internal.time.Time_time.Time):{ var _0 : go._internal.time.Time_time.Time; var _1 : go._internal.time.Time_time.Time; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _start = ({} : go._internal.time.Time_time.Time), _end = ({} : go._internal.time.Time_time.Time);
        var __tmp__ = _t._loc._lookup(_t._unixSec()), __1:go.GoString = __tmp__._0, __2:go.GoInt = __tmp__._1, _startSec:go.GoInt64 = __tmp__._2, _endSec:go.GoInt64 = __tmp__._3, __3:Bool = __tmp__._4;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1175"
        if (_startSec != ((-9223372036854775808i64 : go.GoInt64))) {
            _start = go._internal.time.Time__unixtime._unixTime(_startSec, (0 : go.GoInt32))?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1177"
            _start._setLoc(_t._loc);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1179"
        if (_endSec != ((9223372036854775807i64 : go.GoInt64))) {
            _end = go._internal.time.Time__unixtime._unixTime(_endSec, (0 : go.GoInt32))?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1181"
            _end._setLoc(_t._loc);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1183"
        return { _0 : _start, _1 : _end };
    }
    @:keep
    @:tdfield
    static public function zone( _t:go._internal.time.Time_time.Time):{ var _0 : go.GoString; var _1 : go.GoInt; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _name = ("" : go.GoString), _offset = (0 : go.GoInt);
        {
            var __tmp__ = _t._loc._lookup(_t._unixSec());
            _name = @:tmpset0 __tmp__._0?.__copy__();
            _offset = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1165"
        return { _0 : _name, _1 : _offset };
    }
    @:keep
    @:tdfield
    static public function location( _t:go._internal.time.Time_time.Time):go.Ref<go._internal.time.Time_location.Location> {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _l = _t._loc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1155"
        if (({
            final value = _l;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _l = go._internal.time.Time_utc.uTC;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1158"
        return _l;
    }
    @:keep
    @:tdfield
    static public function in_( _t:go._internal.time.Time_time.Time, _loc:go.Ref<go._internal.time.Time_location.Location>):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1145"
        if (({
            final value = _loc;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1146"
            throw new go.AnyInterface(("time: missing Location in call to Time.In" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1148"
        _t._setLoc(_loc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1149"
        return _t?.__copy__();
    }
    @:keep
    @:tdfield
    static public function local( _t:go._internal.time.Time_time.Time):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1135"
        _t._setLoc(go._internal.time.Time_local.local);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1136"
        return _t?.__copy__();
    }
    @:keep
    @:tdfield
    static public function uTC( _t:go._internal.time.Time_time.Time):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1129"
        _t._setLoc((go.Go.setRef(go._internal.time.Time__utcloc._utcLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1130"
        return _t?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _date( _t:go._internal.time.Time_time.Time, _full:Bool):{ var _0 : go.GoInt; var _1 : go._internal.time.Time_month.Month; var _2 : go.GoInt; var _3 : go.GoInt; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _year = (0 : go.GoInt), _month = ((0 : go.GoInt) : go._internal.time.Time_month.Month), _day = (0 : go.GoInt), _yday = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L962"
        return go._internal.time.Time__absdate._absDate(_t._abs(), _full);
    }
    @:keep
    @:tdfield
    static public function addDate( _t:go._internal.time.Time_time.Time, _years:go.GoInt, _months:go.GoInt, _days:go.GoInt):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t.date(), _year:go.GoInt = __tmp__._0, _month:go._internal.time.Time_month.Month = __tmp__._1, _day:go.GoInt = __tmp__._2;
        var __tmp__ = _t.clock(), _hour:go.GoInt = __tmp__._0, _min:go.GoInt = __tmp__._1, _sec:go.GoInt = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L946"
        return go._internal.time.Time_date.date((_year + _years : go.GoInt), (_month + (_months : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month), (_day + _days : go.GoInt), _hour, _min, _sec, (_t._nsec() : go.GoInt), _t.location())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sub( _t:go._internal.time.Time_time.Time, _u:go._internal.time.Time_time.Time):go._internal.time.Time_duration.Duration {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L885"
        if (((_t._wall & _u._wall : go.GoUInt64) & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            var _te = (_t._ext : go.GoInt64);
            var _ue = (_u._ext : go.GoInt64);
            var _d = ((_te - _ue : go.GoInt64) : go._internal.time.Time_duration.Duration);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L889"
            if (((_d < (0i64 : go._internal.time.Time_duration.Duration) : Bool) && (_te > _ue : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L890"
                return (9223372036854775807i64 : go._internal.time.Time_duration.Duration);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L892"
            if (((_d > (0i64 : go._internal.time.Time_duration.Duration) : Bool) && (_te < _ue : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L893"
                return (-9223372036854775808i64 : go._internal.time.Time_duration.Duration);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L895"
            return _d;
        };
        var _d = ((((_t._sec() - _u._sec() : go.GoInt64) : go._internal.time.Time_duration.Duration) * (1000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration) + ((_t._nsec() - _u._nsec() : go.GoInt32) : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L899"
        if (_u.add(_d).equal(_t?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L901"
            return _d;
        } else if (_t.before(_u?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L903"
            return (-9223372036854775808i64 : go._internal.time.Time_duration.Duration);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L905"
            return (9223372036854775807i64 : go._internal.time.Time_duration.Duration);
        };
    }
    @:keep
    @:tdfield
    static public function add( _t:go._internal.time.Time_time.Time, _d:go._internal.time.Time_duration.Duration):go._internal.time.Time_time.Time {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _dsec = ((_d / (1000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration) : go.GoInt64);
        var _nsec = (_t._nsec() + ((_d % (1000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration) : go.GoInt32) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L859"
        if ((_nsec >= (1000000000 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L860"
            _dsec++;
            _nsec = (_nsec - ((1000000000 : go.GoInt32)) : go.GoInt32);
        } else if ((_nsec < (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L863"
            _dsec--;
            _nsec = (_nsec + ((1000000000 : go.GoInt32)) : go.GoInt32);
        };
        _t._wall = ((_t._wall & (((1073741823i64 : go.GoUInt64) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64) | (_nsec : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L867"
        _t._addSec(_dsec);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L868"
        if ((_t._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            var _te = (_t._ext + (_d : go.GoInt64) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L870"
            if ((((_d < (0i64 : go._internal.time.Time_duration.Duration) : Bool) && (_te > _t._ext : Bool) : Bool) || ((_d > (0i64 : go._internal.time.Time_duration.Duration) : Bool) && (_te < _t._ext : Bool) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L872"
                _t._stripMono();
            } else {
                _t._ext = _te;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L877"
        return _t?.__copy__();
    }
    @:keep
    @:tdfield
    static public function yearDay( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._date(false), __1:go.GoInt = __tmp__._0, __2:go._internal.time.Time_month.Month = __tmp__._1, __3:go.GoInt = __tmp__._2, _yday:go.GoInt = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L606"
        return (_yday + (1 : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function nanosecond( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L599"
        return (_t._nsec() : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function second( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L593"
        return ((_t._abs() % (60i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function minute( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L588"
        return (((_t._abs() % (3600i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt) / (60 : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function hour( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L583"
        return (((_t._abs() % (86400i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt) / (3600 : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function clock( _t:go._internal.time.Time_time.Time):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _hour = (0 : go.GoInt), _min = (0 : go.GoInt), _sec = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L568"
        return go._internal.time.Time__absclock._absClock(_t._abs());
    }
    @:keep
    @:tdfield
    static public function iSOWeek( _t:go._internal.time.Time_time.Time):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _year = (0 : go.GoInt), _week = (0 : go.GoInt);
        var _abs = (_t._abs() : go.GoUInt64);
        var _d = ((4 : go._internal.time.Time_weekday.Weekday) - go._internal.time.Time__absweekday._absWeekday(_abs) : go._internal.time.Time_weekday.Weekday);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L557"
        if (_d == ((4 : go._internal.time.Time_weekday.Weekday))) {
            _d = (-3 : go._internal.time.Time_weekday.Weekday);
        };
        _abs = (_abs + (((_d : go.GoUInt64) * (86400i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        var __tmp__ = go._internal.time.Time__absdate._absDate(_abs, false), _year:go.GoInt = __tmp__._0, __1:go._internal.time.Time_month.Month = __tmp__._1, __2:go.GoInt = __tmp__._2, _yday:go.GoInt = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L563"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; } = { _0 : _year, _1 : ((_yday / (7 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt) };
            _year = __tmp__._0;
            _week = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function weekday( _t:go._internal.time.Time_time.Time):go._internal.time.Time_weekday.Weekday {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L529"
        return go._internal.time.Time__absweekday._absWeekday(_t._abs());
    }
    @:keep
    @:tdfield
    static public function day( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._date(true), __1:go.GoInt = __tmp__._0, __2:go._internal.time.Time_month.Month = __tmp__._1, _day:go.GoInt = __tmp__._2, __3:go.GoInt = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L524"
        return _day;
    }
    @:keep
    @:tdfield
    static public function month( _t:go._internal.time.Time_time.Time):go._internal.time.Time_month.Month {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._date(true), __1:go.GoInt = __tmp__._0, _month:go._internal.time.Time_month.Month = __tmp__._1, __2:go.GoInt = __tmp__._2, __3:go.GoInt = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L518"
        return _month;
    }
    @:keep
    @:tdfield
    static public function year( _t:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._date(false), _year:go.GoInt = __tmp__._0, __1:go._internal.time.Time_month.Month = __tmp__._1, __2:go.GoInt = __tmp__._2, __3:go.GoInt = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L512"
        return _year;
    }
    @:keep
    @:tdfield
    static public function date( _t:go._internal.time.Time_time.Time):{ var _0 : go.GoInt; var _1 : go._internal.time.Time_month.Month; var _2 : go.GoInt; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _year = (0 : go.GoInt), _month = ((0 : go.GoInt) : go._internal.time.Time_month.Month), _day = (0 : go.GoInt);
        {
            var __tmp__ = _t._date(true);
            _year = @:tmpset0 __tmp__._0;
            _month = @:tmpset0 __tmp__._1;
            _day = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L506"
        return { _0 : _year, _1 : _month, _2 : _day };
    }
    @:keep
    @:tdfield
    static public function _locabs( _t:go._internal.time.Time_time.Time):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoUInt64; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _name = ("" : go.GoString), _offset = (0 : go.GoInt), _abs = (0 : go.GoUInt64);
        var _l = _t._loc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L483"
        if ((({
            final value = _l;
            (value == null || (value : Dynamic).__nil__);
        }) || (_l == (go.Go.setRef(go._internal.time.Time__localloc._localLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>)) : Bool)) {
            _l = _l._get();
        };
        var _sec = (_t._unixSec() : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L488"
        if (_l != ((go.Go.setRef(go._internal.time.Time__utcloc._utcLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L489"
            if (((({
                final value = (@:checkr _l ?? throw "null pointer dereference")._cacheZone;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _l ?? throw "null pointer dereference")._cacheStart <= _sec : Bool) : Bool) && (_sec < (@:checkr _l ?? throw "null pointer dereference")._cacheEnd : Bool) : Bool)) {
                _name = (@:checkr (@:checkr _l ?? throw "null pointer dereference")._cacheZone ?? throw "null pointer dereference")._name?.__copy__();
                _offset = (@:checkr (@:checkr _l ?? throw "null pointer dereference")._cacheZone ?? throw "null pointer dereference")._offset;
            } else {
                {
                    var __tmp__ = _l._lookup(_sec);
                    _name = @:tmpset0 __tmp__._0?.__copy__();
                    _offset = @:tmpset0 __tmp__._1;
                };
            };
            _sec = (_sec + ((_offset : go.GoInt64)) : go.GoInt64);
        } else {
            _name = ("UTC" : go.GoString);
        };
        _abs = ((_sec + (9223372028715321600i64 : go.GoInt64) : go.GoInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L500"
        return { _0 : _name, _1 : _offset, _2 : _abs };
    }
    @:keep
    @:tdfield
    static public function _abs( _t:go._internal.time.Time_time.Time):go.GoUInt64 {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _l = _t._loc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L464"
        if ((({
            final value = _l;
            (value == null || (value : Dynamic).__nil__);
        }) || (_l == (go.Go.setRef(go._internal.time.Time__localloc._localLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>)) : Bool)) {
            _l = _l._get();
        };
        var _sec = (_t._unixSec() : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L468"
        if (_l != ((go.Go.setRef(go._internal.time.Time__utcloc._utcLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L469"
            if (((({
                final value = (@:checkr _l ?? throw "null pointer dereference")._cacheZone;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _l ?? throw "null pointer dereference")._cacheStart <= _sec : Bool) : Bool) && (_sec < (@:checkr _l ?? throw "null pointer dereference")._cacheEnd : Bool) : Bool)) {
                _sec = (_sec + (((@:checkr (@:checkr _l ?? throw "null pointer dereference")._cacheZone ?? throw "null pointer dereference")._offset : go.GoInt64)) : go.GoInt64);
            } else {
                var __tmp__ = _l._lookup(_sec), __1:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, __2:go.GoInt64 = __tmp__._2, __3:go.GoInt64 = __tmp__._3, __4:Bool = __tmp__._4;
                _sec = (_sec + ((_offset : go.GoInt64)) : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L476"
        return ((_sec + (9223372028715321600i64 : go.GoInt64) : go.GoInt64) : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function isZero( _t:go._internal.time.Time_time.Time):Bool {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L456"
        return ((_t._sec() == (0i64 : go.GoInt64)) && (_t._nsec() == (0 : go.GoInt32)) : Bool);
    }
    @:keep
    @:tdfield
    static public function equal( _t:go._internal.time.Time_time.Time, _u:go._internal.time.Time_time.Time):Bool {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L296"
        if (((_t._wall & _u._wall : go.GoUInt64) & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L297"
            return _t._ext == (_u._ext);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L299"
        return ((_t._sec() == _u._sec()) && (_t._nsec() == _u._nsec()) : Bool);
    }
    @:keep
    @:tdfield
    static public function compare( _t:go._internal.time.Time_time.Time, _u:go._internal.time.Time_time.Time):go.GoInt {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _tc:go.GoInt64 = (0 : go.GoInt64), _uc:go.GoInt64 = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L273"
        if (((_t._wall & _u._wall : go.GoUInt64) & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            {
                final __tmp__0 = _t._ext;
                final __tmp__1 = _u._ext;
                _tc = @:binopAssign __tmp__0;
                _uc = @:binopAssign __tmp__1;
            };
        } else {
            {
                final __tmp__0 = _t._sec();
                final __tmp__1 = _u._sec();
                _tc = @:binopAssign __tmp__0;
                _uc = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L277"
            if (_tc == (_uc)) {
                {
                    final __tmp__0 = (_t._nsec() : go.GoInt64);
                    final __tmp__1 = (_u._nsec() : go.GoInt64);
                    _tc = @:binopAssign __tmp__0;
                    _uc = @:binopAssign __tmp__1;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L281"
        if ((_tc < _uc : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L283"
            return (-1 : go.GoInt);
        } else if ((_tc > _uc : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L285"
            return (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L287"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function before( _t:go._internal.time.Time_time.Time, _u:go._internal.time.Time_time.Time):Bool {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L261"
        if (((_t._wall & _u._wall : go.GoUInt64) & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L262"
            return (_t._ext < _u._ext : Bool);
        };
        var _ts = (_t._sec() : go.GoInt64);
        var _us = (_u._sec() : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L266"
        return ((_ts < _us : Bool) || (_ts == (_us) && (_t._nsec() < _u._nsec() : Bool) : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function after( _t:go._internal.time.Time_time.Time, _u:go._internal.time.Time_time.Time):Bool {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L251"
        if (((_t._wall & _u._wall : go.GoUInt64) & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L252"
            return (_t._ext > _u._ext : Bool);
        };
        var _ts = (_t._sec() : go.GoInt64);
        var _us = (_u._sec() : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L256"
        return ((_ts > _us : Bool) || (_ts == (_us) && (_t._nsec() > _u._nsec() : Bool) : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function _mono( _t:go.Ref<go._internal.time.Time_time.Time>):go.GoInt64 {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L243"
        if (((@:checkr _t ?? throw "null pointer dereference")._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L244"
            return (0i64 : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L246"
        return (@:checkr _t ?? throw "null pointer dereference")._ext;
    }
    @:keep
    @:tdfield
    static public function _setMono( _t:go.Ref<go._internal.time.Time_time.Time>, _m:go.GoInt64):Void {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L227"
        if (((@:checkr _t ?? throw "null pointer dereference")._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
            var _sec = ((@:checkr _t ?? throw "null pointer dereference")._ext : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L229"
            if (((_sec < (59453308800i64 : go.GoInt64) : Bool) || ((68043243391i64 : go.GoInt64) < _sec : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L230"
                return;
            };
            (@:checkr _t ?? throw "null pointer dereference")._wall = ((@:checkr _t ?? throw "null pointer dereference")._wall | (((-9223372036854775808i64 : go.GoUInt64) | (((_sec - (59453308800i64 : go.GoInt64) : go.GoInt64) : go.GoUInt64) << (30i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        };
        (@:checkr _t ?? throw "null pointer dereference")._ext = _m;
    }
    @:keep
    @:tdfield
    static public function _stripMono( _t:go.Ref<go._internal.time.Time_time.Time>):Void {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L216"
        if (((@:checkr _t ?? throw "null pointer dereference")._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            (@:checkr _t ?? throw "null pointer dereference")._ext = _t._sec();
            (@:checkr _t ?? throw "null pointer dereference")._wall = ((@:checkr _t ?? throw "null pointer dereference")._wall & ((1073741823i64 : go.GoUInt64)) : go.GoUInt64);
        };
    }
    @:keep
    @:tdfield
    static public function _setLoc( _t:go.Ref<go._internal.time.Time_time.Time>, _loc:go.Ref<go._internal.time.Time_location.Location>):Void {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L207"
        if (_loc == ((go.Go.setRef(go._internal.time.Time__utcloc._utcLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>))) {
            _loc = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L210"
        _t._stripMono();
        (@:checkr _t ?? throw "null pointer dereference")._loc = _loc;
    }
    @:keep
    @:tdfield
    static public function _addSec( _t:go.Ref<go._internal.time.Time_time.Time>, _d:go.GoInt64):Void {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L182"
        if (((@:checkr _t ?? throw "null pointer dereference")._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            var _sec = ((((@:checkr _t ?? throw "null pointer dereference")._wall << (1i64 : go.GoUInt64) : go.GoUInt64) >> (31i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64);
            var _dsec = (_sec + _d : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L185"
            if ((((0i64 : go.GoInt64) <= _dsec : Bool) && (_dsec <= (8589934591i64 : go.GoInt64) : Bool) : Bool)) {
                (@:checkr _t ?? throw "null pointer dereference")._wall = ((((@:checkr _t ?? throw "null pointer dereference")._wall & (1073741823i64 : go.GoUInt64) : go.GoUInt64) | ((_dsec : go.GoUInt64) << (30i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L187"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L191"
            _t._stripMono();
        };
        var _sum = ((@:checkr _t ?? throw "null pointer dereference")._ext + _d : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L196"
        if (((_sum > (@:checkr _t ?? throw "null pointer dereference")._ext : Bool)) == ((_d > (0i64 : go.GoInt64) : Bool))) {
            (@:checkr _t ?? throw "null pointer dereference")._ext = _sum;
        } else if ((_d > (0i64 : go.GoInt64) : Bool)) {
            (@:checkr _t ?? throw "null pointer dereference")._ext = (9223372036854775807i64 : go.GoInt64);
        } else {
            (@:checkr _t ?? throw "null pointer dereference")._ext = (-9223372036854775807i64 : go.GoInt64);
        };
    }
    @:keep
    @:tdfield
    static public function _unixSec( _t:go.Ref<go._internal.time.Time_time.Time>):go.GoInt64 {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L178"
        return (_t._sec() + (-62135596800i64 : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _sec( _t:go.Ref<go._internal.time.Time_time.Time>):go.GoInt64 {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L171"
        if (((@:checkr _t ?? throw "null pointer dereference")._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L172"
            return ((59453308800i64 : go.GoInt64) + ((((@:checkr _t ?? throw "null pointer dereference")._wall << (1i64 : go.GoUInt64) : go.GoUInt64) >> (31i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64) : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L174"
        return (@:checkr _t ?? throw "null pointer dereference")._ext;
    }
    @:keep
    @:tdfield
    static public function _nsec( _t:go.Ref<go._internal.time.Time_time.Time>):go.GoInt32 {
        @:recv var _t:go.Ref<go._internal.time.Time_time.Time> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L166"
        return (((@:checkr _t ?? throw "null pointer dereference")._wall & (1073741823i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function _appendStrictRFC3339( _t:go._internal.time.Time_time.Time, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _n0 = (_b.length : go.GoInt);
        _b = _t._appendFormatRFC3339(_b, true);
        var _num2 = function(_b:go.Slice<go.GoUInt8>):go.GoUInt8 {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L69"
            return (((10 : go.GoUInt8) * ((_b[(0 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8) + ((_b[(1 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L70"
        if (_b[(_n0 + ((("9999" : go.GoString) : go.GoString).length) : go.GoInt)] != ((45 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L72"
            return { _0 : _b, _1 : go._internal.errors.Errors_new_.new_(("year outside of range [0,9999]" : go.GoString)) };
        } else if (_b[((_b.length) - (1 : go.GoInt) : go.GoInt)] != ((90 : go.GoUInt8))) {
            var _c = (_b[((_b.length) - ((("Z07:00" : go.GoString) : go.GoString).length) : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L75"
            if ((((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) || (_num2((_b.__slice__(((_b.length) - ((("07:00" : go.GoString) : go.GoString).length) : go.GoInt)) : go.Slice<go.GoUInt8>)) >= (24 : go.GoUInt8) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L76"
                return { _0 : _b, _1 : go._internal.errors.Errors_new_.new_(("timezone hour outside of range [0,23]" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L79"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _appendFormatRFC3339( _t:go._internal.time.Time_time.Time, _b:go.Slice<go.GoUInt8>, _nanos:Bool):go.Slice<go.GoUInt8> {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._locabs(), __1:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, _abs:go.GoUInt64 = __tmp__._2;
        var __tmp__ = go._internal.time.Time__absdate._absDate(_abs, true), _year:go.GoInt = __tmp__._0, _month:go._internal.time.Time_month.Month = __tmp__._1, _day:go.GoInt = __tmp__._2, __2:go.GoInt = __tmp__._3;
        _b = go._internal.time.Time__appendint._appendInt(_b, _year, (4 : go.GoInt));
        _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.time.Time__appendint._appendInt(_b, (_month : go.GoInt), (2 : go.GoInt));
        _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.time.Time__appendint._appendInt(_b, _day, (2 : go.GoInt));
        _b = (_b.__append__((84 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        var __tmp__ = go._internal.time.Time__absclock._absClock(_abs), _hour:go.GoInt = __tmp__._0, _min:go.GoInt = __tmp__._1, _sec:go.GoInt = __tmp__._2;
        _b = go._internal.time.Time__appendint._appendInt(_b, _hour, (2 : go.GoInt));
        _b = (_b.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.time.Time__appendint._appendInt(_b, _min, (2 : go.GoInt));
        _b = (_b.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.time.Time__appendint._appendInt(_b, _sec, (2 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L39"
        if (_nanos) {
            var _std = (go._internal.time.Time__stdfracsecond._stdFracSecond((35 : go.GoInt), (9 : go.GoInt), (46 : go.GoInt)) : go.GoInt);
            _b = go._internal.time.Time__appendnano._appendNano(_b, _t.nanosecond(), _std);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L44"
        if (_offset == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L45"
            return (_b.__append__((90 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _zone = (_offset / (60 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L50"
        if ((_zone < (0 : go.GoInt) : Bool)) {
            _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _zone = -_zone;
        } else {
            _b = (_b.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        _b = go._internal.time.Time__appendint._appendInt(_b, (_zone / (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
        _b = (_b.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = go._internal.time.Time__appendint._appendInt(_b, (_zone % (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format_rfc3339.go#L59"
        return _b;
    }
    @:keep
    @:tdfield
    static public function _appendFormat( _t:go._internal.time.Time_time.Time, _b:go.Slice<go.GoUInt8>, _layout:go.GoString):go.Slice<go.GoUInt8> {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var __tmp__ = _t._locabs(), _name:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, _abs:go.GoUInt64 = __tmp__._2;
var _year:go.GoInt = (-1 : go.GoInt), _month:go._internal.time.Time_month.Month = ((0 : go.GoInt) : go._internal.time.Time_month.Month), _day:go.GoInt = (0 : go.GoInt), _yday:go.GoInt = (0 : go.GoInt), _hour:go.GoInt = (-1 : go.GoInt), _min:go.GoInt = (0 : go.GoInt), _sec:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L662"
        while (_layout != ((go.Go.str() : go.GoString))) {
            var __tmp__ = go._internal.time.Time__nextstdchunk._nextStdChunk(_layout?.__copy__()), _prefix:go.GoString = __tmp__._0, _std:go.GoInt = __tmp__._1, _suffix:go.GoString = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L664"
            if (_prefix != ((go.Go.str() : go.GoString))) {
                _b = (_b.__append__(...(_prefix : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L667"
            if (_std == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L668"
                break;
            };
            _layout = _suffix?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L673"
            if (((_year < (0 : go.GoInt) : Bool) && ((_std & (256 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
                {
                    var __tmp__ = go._internal.time.Time__absdate._absDate(_abs, true);
                    _year = @:tmpset0 __tmp__._0;
                    _month = @:tmpset0 __tmp__._1;
                    _day = @:tmpset0 __tmp__._2;
                    _yday = @:tmpset0 __tmp__._3;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L675"
                _yday++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L679"
            if (((_hour < (0 : go.GoInt) : Bool) && ((_std & (512 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
                {
                    var __tmp__ = go._internal.time.Time__absclock._absClock(_abs);
                    _hour = @:tmpset0 __tmp__._0;
                    _min = @:tmpset0 __tmp__._1;
                    _sec = @:tmpset0 __tmp__._2;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L683"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = (_std & (65535 : go.GoInt) : go.GoInt);
                        if (__value__ == ((276 : go.GoInt))) {
                            var _y = (_year : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L686"
                            if ((_y < (0 : go.GoInt) : Bool)) {
                                _y = -_y;
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, (_y % (100 : go.GoInt) : go.GoInt), (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((275 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _year, (4 : go.GoInt));
                            break;
                        } else if (__value__ == ((258 : go.GoInt))) {
                            _b = (_b.__append__(...(((_month.string() : go.GoString).__slice__(0, (3 : go.GoInt)) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            break;
                        } else if (__value__ == ((257 : go.GoInt))) {
                            var _m = ((_month.string() : go.GoString)?.__copy__() : go.GoString);
                            _b = (_b.__append__(...(_m : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            break;
                        } else if (__value__ == ((259 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, (_month : go.GoInt), (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((260 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, (_month : go.GoInt), (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((262 : go.GoInt))) {
                            _b = (_b.__append__(...(((go._internal.time.Time__absweekday._absWeekday(_abs).string() : go.GoString).__slice__(0, (3 : go.GoInt)) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            break;
                        } else if (__value__ == ((261 : go.GoInt))) {
                            var _s = ((go._internal.time.Time__absweekday._absWeekday(_abs).string() : go.GoString)?.__copy__() : go.GoString);
                            _b = (_b.__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            break;
                        } else if (__value__ == ((263 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _day, (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((264 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L709"
                            if ((_day < (10 : go.GoInt) : Bool)) {
                                _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, _day, (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((265 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _day, (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((266 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L716"
                            if ((_yday < (100 : go.GoInt) : Bool)) {
                                _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L718"
                                if ((_yday < (10 : go.GoInt) : Bool)) {
                                    _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                };
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, _yday, (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((267 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _yday, (3 : go.GoInt));
                            break;
                        } else if (__value__ == ((524 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _hour, (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((525 : go.GoInt))) {
                            var _hr = (_hour % (12 : go.GoInt) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L730"
                            if (_hr == ((0 : go.GoInt))) {
                                _hr = (12 : go.GoInt);
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, _hr, (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((526 : go.GoInt))) {
                            var _hr = (_hour % (12 : go.GoInt) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L737"
                            if (_hr == ((0 : go.GoInt))) {
                                _hr = (12 : go.GoInt);
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, _hr, (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((527 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _min, (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((528 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _min, (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((529 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _sec, (0 : go.GoInt));
                            break;
                        } else if (__value__ == ((530 : go.GoInt))) {
                            _b = go._internal.time.Time__appendint._appendInt(_b, _sec, (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((533 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L750"
                            if ((_hour >= (12 : go.GoInt) : Bool)) {
                                _b = (_b.__append__(...((("PM" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            } else {
                                _b = (_b.__append__(...((("AM" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            };
                            break;
                        } else if (__value__ == ((534 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L756"
                            if ((_hour >= (12 : go.GoInt) : Bool)) {
                                _b = (_b.__append__(...((("pm" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            } else {
                                _b = (_b.__append__(...((("am" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                            };
                            break;
                        } else if (__value__ == ((24 : go.GoInt)) || __value__ == ((27 : go.GoInt)) || __value__ == ((25 : go.GoInt)) || __value__ == ((26 : go.GoInt)) || __value__ == ((28 : go.GoInt)) || __value__ == ((29 : go.GoInt)) || __value__ == ((32 : go.GoInt)) || __value__ == ((30 : go.GoInt)) || __value__ == ((31 : go.GoInt)) || __value__ == ((33 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L764"
                            if (((_offset == (0 : go.GoInt)) && (((((_std == ((24 : go.GoInt)) || _std == ((27 : go.GoInt)) : Bool) || _std == ((25 : go.GoInt)) : Bool) || _std == ((26 : go.GoInt)) : Bool) || (_std == (28 : go.GoInt)) : Bool)) : Bool)) {
                                _b = (_b.__append__((90 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L766"
                                break;
                            };
                            var _zone = (_offset / (60 : go.GoInt) : go.GoInt);
                            var _absoffset = (_offset : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L770"
                            if ((_zone < (0 : go.GoInt) : Bool)) {
                                _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                _zone = -_zone;
                                _absoffset = -_absoffset;
                            } else {
                                _b = (_b.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, (_zone / (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L778"
                            if ((((_std == ((27 : go.GoInt)) || _std == ((32 : go.GoInt)) : Bool) || _std == ((28 : go.GoInt)) : Bool) || (_std == (33 : go.GoInt)) : Bool)) {
                                _b = (_b.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L781"
                            if (((_std != (31 : go.GoInt)) && (_std != (26 : go.GoInt)) : Bool)) {
                                _b = go._internal.time.Time__appendint._appendInt(_b, (_zone % (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L786"
                            if ((((_std == ((25 : go.GoInt)) || _std == ((30 : go.GoInt)) : Bool) || _std == ((33 : go.GoInt)) : Bool) || (_std == (28 : go.GoInt)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L787"
                                if (((_std == (33 : go.GoInt)) || (_std == (28 : go.GoInt)) : Bool)) {
                                    _b = (_b.__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                };
                                _b = go._internal.time.Time__appendint._appendInt(_b, (_absoffset % (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
                            };
                            break;
                        } else if (__value__ == ((23 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L794"
                            if (_name != ((go.Go.str() : go.GoString))) {
                                _b = (_b.__append__(...(_name : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L796"
                                break;
                            };
                            var _zone = (_offset / (60 : go.GoInt) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L801"
                            if ((_zone < (0 : go.GoInt) : Bool)) {
                                _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                                _zone = -_zone;
                            } else {
                                _b = (_b.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                            };
                            _b = go._internal.time.Time__appendint._appendInt(_b, (_zone / (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
                            _b = go._internal.time.Time__appendint._appendInt(_b, (_zone % (60 : go.GoInt) : go.GoInt), (2 : go.GoInt));
                            break;
                        } else if (__value__ == ((34 : go.GoInt)) || __value__ == ((35 : go.GoInt))) {
                            _b = go._internal.time.Time__appendnano._appendNano(_b, _t.nanosecond(), _std);
                            break;
                        };
                    };
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L813"
        return _b;
    }
    @:keep
    @:tdfield
    static public function appendFormat( _t:go._internal.time.Time_time.Time, _b:go.Slice<go.GoUInt8>, _layout:go.GoString):go.Slice<go.GoUInt8> {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L638"
        {
            final __value__ = _layout;
            if (__value__ == (("2006-01-02T15:04:05Z07:00" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L640"
                return _t._appendFormatRFC3339(_b, false);
            } else if (__value__ == (("2006-01-02T15:04:05.999999999Z07:00" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L642"
                return _t._appendFormatRFC3339(_b, true);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L644"
                return _t._appendFormat(_b, _layout?.__copy__());
            };
        };
    }
    @:keep
    @:tdfield
    static public function format( _t:go._internal.time.Time_time.Time, _layout:go.GoString):go.GoString {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        {};
        var _b:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _max = ((_layout.length) + (10 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L624"
        if ((_max < (64 : go.GoInt) : Bool)) {
            var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
            _b = (_buf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        } else {
            _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _max).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        _b = _t.appendFormat(_b, _layout?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L631"
        return (_b : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function goString( _t:go._internal.time.Time_time.Time):go.GoString {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _abs = (_t._abs() : go.GoUInt64);
        var __tmp__ = go._internal.time.Time__absdate._absDate(_abs, true), _year:go.GoInt = __tmp__._0, _month:go._internal.time.Time_month.Month = __tmp__._1, _day:go.GoInt = __tmp__._2, __1:go.GoInt = __tmp__._3;
        var __tmp__ = go._internal.time.Time__absclock._absClock(_abs), _hour:go.GoInt = __tmp__._0, _minute:go.GoInt = __tmp__._1, _second:go.GoInt = __tmp__._2;
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((("time.Date(9999, time.September, 31, 23, 59, 59, 999999999, time.Local)" : go.GoString) : go.GoString).length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...((("time.Date(" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = go._internal.time.Time__appendint._appendInt(_buf, _year, (0 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L566"
        if ((((1 : go._internal.time.Time_month.Month) <= _month : Bool) && (_month <= (12 : go._internal.time.Time_month.Month) : Bool) : Bool)) {
            _buf = (_buf.__append__(...(((", time." : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...(go._internal.time.Time__longmonthnames._longMonthNames[((_month - (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month) : go.GoInt)] : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        } else {
            _buf = go._internal.time.Time__appendint._appendInt(_buf, (_month : go.GoInt), (0 : go.GoInt));
        };
        _buf = (_buf.__append__(...(((", " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = go._internal.time.Time__appendint._appendInt(_buf, _day, (0 : go.GoInt));
        _buf = (_buf.__append__(...(((", " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = go._internal.time.Time__appendint._appendInt(_buf, _hour, (0 : go.GoInt));
        _buf = (_buf.__append__(...(((", " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = go._internal.time.Time__appendint._appendInt(_buf, _minute, (0 : go.GoInt));
        _buf = (_buf.__append__(...(((", " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = go._internal.time.Time__appendint._appendInt(_buf, _second, (0 : go.GoInt));
        _buf = (_buf.__append__(...(((", " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = go._internal.time.Time__appendint._appendInt(_buf, _t.nanosecond(), (0 : go.GoInt));
        _buf = (_buf.__append__(...(((", " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L585"
        {
            var _loc = _t.location();
            {
                final __value__ = _loc;
                if (__value__ == (go._internal.time.Time_utc.uTC) || ({
                    final value = __value__;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    _buf = (_buf.__append__(...((("time.UTC" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                } else if (__value__ == (go._internal.time.Time_local.local)) {
                    _buf = (_buf.__append__(...((("time.Local" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                } else {
                    _buf = (_buf.__append__(...((("time.Location(" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _buf = (_buf.__append__(...(go._internal.time.Time__quote._quote((@:checkr _loc ?? throw "null pointer dereference")._name?.__copy__()) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _buf = (_buf.__append__((41 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
            };
        };
        _buf = (_buf.__append__((41 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L611"
        return (_buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function string( _t:go._internal.time.Time_time.Time):go.GoString {
        @:recv var _t:go._internal.time.Time_time.Time = _t?.__copy__();
        var _s = (_t.format(("2006-01-02 15:04:05.999999999 -0700 MST" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L531"
        if ((_t._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            var _m2 = (_t._ext : go.GoUInt64);
            var _sign = ((43 : go.GoUInt8) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L534"
            if ((_t._ext < (0i64 : go.GoInt64) : Bool)) {
                _sign = (45 : go.GoUInt8);
                _m2 = -_m2;
            };
            var __tv0 = (_m2 / (1000000000i64 : go.GoUInt64) : go.GoUInt64), __tv1 = (_m2 % (1000000000i64 : go.GoUInt64) : go.GoUInt64);
var _m2 = __tv1, _m1 = __tv0;
            var __tv0 = (_m1 / (1000000000i64 : go.GoUInt64) : go.GoUInt64), __tv1 = (_m1 % (1000000000i64 : go.GoUInt64) : go.GoUInt64);
var _m1 = __tv1, _m0 = __tv0;
            var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (24 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...(((" m=" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(_sign) : go.Slice<go.GoUInt8>);
            var _wid = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L544"
            if (_m0 != ((0i64 : go.GoUInt64))) {
                _buf = go._internal.time.Time__appendint._appendInt(_buf, (_m0 : go.GoInt), (0 : go.GoInt));
                _wid = (9 : go.GoInt);
            };
            _buf = go._internal.time.Time__appendint._appendInt(_buf, (_m1 : go.GoInt), _wid);
            _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _buf = go._internal.time.Time__appendint._appendInt(_buf, (_m2 : go.GoInt), (9 : go.GoInt));
            _s = (_s + ((_buf : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L553"
        return _s?.__copy__();
    }
}
