package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Location_asInterface) class Location_static_extension {
    @:keep
    @:tdfield
    static public function _lookupName( _l:go.Ref<go._internal.time.Time_location.Location>, _name:go.GoString, _unix:go.GoInt64):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _l:go.Ref<go._internal.time.Time_location.Location> = _l;
        var _offset = (0 : go.GoInt), _ok = false;
        _l = _l._get();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L617"
        if ((@:checkr _l ?? throw "null pointer dereference")._zone != null) for (_i => _ in (@:checkr _l ?? throw "null pointer dereference")._zone) {
            var _zone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L619"
            if ((@:checkr _zone ?? throw "null pointer dereference")._name == (_name)) {
                var __tmp__ = _l._lookup((_unix - ((@:checkr _zone ?? throw "null pointer dereference")._offset : go.GoInt64) : go.GoInt64)), _nam:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, __1:go.GoInt64 = __tmp__._2, __2:go.GoInt64 = __tmp__._3, __3:Bool = __tmp__._4;
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L621"
                if (_nam == ((@:checkr _zone ?? throw "null pointer dereference")._name)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L622"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _offset, _1 : true };
                        _offset = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L628"
        if ((@:checkr _l ?? throw "null pointer dereference")._zone != null) for (_i => _ in (@:checkr _l ?? throw "null pointer dereference")._zone) {
            var _zone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L630"
            if ((@:checkr _zone ?? throw "null pointer dereference")._name == (_name)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L631"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (@:checkr _zone ?? throw "null pointer dereference")._offset, _1 : true };
                    _offset = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L636"
        return { _0 : _offset, _1 : _ok };
    }
    @:keep
    @:tdfield
    static public function _firstZoneUsed( _l:go.Ref<go._internal.time.Time_location.Location>):Bool return false;
    @:keep
    @:tdfield
    static public function _lookupFirstZone( _l:go.Ref<go._internal.time.Time_location.Location>):go.GoInt {
        @:recv var _l:go.Ref<go._internal.time.Time_location.Location> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L231"
        if (!_l._firstZoneUsed()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L232"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L236"
        if (((((@:checkr _l ?? throw "null pointer dereference")._tx.length) > (0 : go.GoInt) : Bool) && (@:checkr _l ?? throw "null pointer dereference")._zone[((@:checkr _l ?? throw "null pointer dereference")._tx[(0 : go.GoInt)]._index : go.GoInt)]._isDST : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L237"
            {
                var _zi = (((@:checkr _l ?? throw "null pointer dereference")._tx[(0 : go.GoInt)]._index : go.GoInt) - (1 : go.GoInt) : go.GoInt);
                while ((_zi >= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L238"
                    if (!(@:checkr _l ?? throw "null pointer dereference")._zone[(_zi : go.GoInt)]._isDST) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L239"
                        return _zi;
                    };
                    _zi--;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L245"
        if ((@:checkr _l ?? throw "null pointer dereference")._zone != null) for (_zi => _ in (@:checkr _l ?? throw "null pointer dereference")._zone) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L246"
            if (!(@:checkr _l ?? throw "null pointer dereference")._zone[(_zi : go.GoInt)]._isDST) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L247"
                return _zi;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L252"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _lookup( _l:go.Ref<go._internal.time.Time_location.Location>, _sec:go.GoInt64):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; } {
        @:recv var _l:go.Ref<go._internal.time.Time_location.Location> = _l;
        var _name = ("" : go.GoString), _offset = (0 : go.GoInt), _start = (0 : go.GoInt64), _end = (0 : go.GoInt64), _isDST = false;
        _l = _l._get();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L148"
        if (((@:checkr _l ?? throw "null pointer dereference")._zone.length) == ((0 : go.GoInt))) {
            _name = ("UTC" : go.GoString);
            _offset = (0 : go.GoInt);
            _start = (-9223372036854775808i64 : go.GoInt64);
            _end = (9223372036854775807i64 : go.GoInt64);
            _isDST = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L154"
            return { _0 : _name, _1 : _offset, _2 : _start, _3 : _end, _4 : _isDST };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L157"
        {
            var _zone = (@:checkr _l ?? throw "null pointer dereference")._cacheZone;
            if (((({
                final value = _zone;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _l ?? throw "null pointer dereference")._cacheStart <= _sec : Bool) : Bool) && (_sec < (@:checkr _l ?? throw "null pointer dereference")._cacheEnd : Bool) : Bool)) {
                _name = (@:checkr _zone ?? throw "null pointer dereference")._name?.__copy__();
                _offset = (@:checkr _zone ?? throw "null pointer dereference")._offset;
                _start = (@:checkr _l ?? throw "null pointer dereference")._cacheStart;
                _end = (@:checkr _l ?? throw "null pointer dereference")._cacheEnd;
                _isDST = (@:checkr _zone ?? throw "null pointer dereference")._isDST;
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L163"
                return { _0 : _name, _1 : _offset, _2 : _start, _3 : _end, _4 : _isDST };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L166"
        if ((((@:checkr _l ?? throw "null pointer dereference")._tx.length == (0 : go.GoInt)) || (_sec < (@:checkr _l ?? throw "null pointer dereference")._tx[(0 : go.GoInt)]._when : Bool) : Bool)) {
            var _zone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(_l._lookupFirstZone() : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
            _name = (@:checkr _zone ?? throw "null pointer dereference")._name?.__copy__();
            _offset = (@:checkr _zone ?? throw "null pointer dereference")._offset;
            _start = (-9223372036854775808i64 : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L171"
            if ((((@:checkr _l ?? throw "null pointer dereference")._tx.length) > (0 : go.GoInt) : Bool)) {
                _end = (@:checkr _l ?? throw "null pointer dereference")._tx[(0 : go.GoInt)]._when;
            } else {
                _end = (9223372036854775807i64 : go.GoInt64);
            };
            _isDST = (@:checkr _zone ?? throw "null pointer dereference")._isDST;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L177"
            return { _0 : _name, _1 : _offset, _2 : _start, _3 : _end, _4 : _isDST };
        };
        var _tx = (@:checkr _l ?? throw "null pointer dereference")._tx;
        _end = (9223372036854775807i64 : go.GoInt64);
        var _lo = (0 : go.GoInt);
        var _hi = (_tx.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L186"
        while (((_hi - _lo : go.GoInt) > (1 : go.GoInt) : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoInt)) / (2 : go.GoInt) : go.GoInt) : go.GoInt);
            var _lim = (_tx[(_m : go.GoInt)]._when : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L189"
            if ((_sec < _lim : Bool)) {
                _end = _lim;
                _hi = _m;
            } else {
                _lo = _m;
            };
        };
        var _zone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(_tx[(_lo : go.GoInt)]._index : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
        _name = (@:checkr _zone ?? throw "null pointer dereference")._name?.__copy__();
        _offset = (@:checkr _zone ?? throw "null pointer dereference")._offset;
        _start = _tx[(_lo : go.GoInt)]._when;
        _isDST = (@:checkr _zone ?? throw "null pointer dereference")._isDST;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L205"
        if (((_lo == ((_tx.length) - (1 : go.GoInt) : go.GoInt)) && ((@:checkr _l ?? throw "null pointer dereference")._extend != (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L206"
            {
                var __tmp__ = go._internal.time.Time__tzset._tzset((@:checkr _l ?? throw "null pointer dereference")._extend?.__copy__(), _start, _sec), _ename:go.GoString = __tmp__._0, _eoffset:go.GoInt = __tmp__._1, _estart:go.GoInt64 = __tmp__._2, _eend:go.GoInt64 = __tmp__._3, _eisDST:Bool = __tmp__._4, _ok:Bool = __tmp__._5;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L207"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; } = { _0 : _ename?.__copy__(), _1 : _eoffset, _2 : _estart, _3 : _eend, _4 : _eisDST };
                        _name = __tmp__._0;
                        _offset = __tmp__._1;
                        _start = __tmp__._2;
                        _end = __tmp__._3;
                        _isDST = __tmp__._4;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L211"
        return { _0 : _name, _1 : _offset, _2 : _start, _3 : _end, _4 : _isDST };
    }
    @:keep
    @:tdfield
    static public function string( _l:go.Ref<go._internal.time.Time_location.Location>):go.GoString {
        @:recv var _l:go.Ref<go._internal.time.Time_location.Location> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L100"
        return _l._get()._name?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _get( _l:go.Ref<go._internal.time.Time_location.Location>):go.Ref<go._internal.time.Time_location.Location> {
        @:recv var _l:go.Ref<go._internal.time.Time_location.Location> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L88"
        if (({
            final value = _l;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L89"
            return (go.Go.setRef(go._internal.time.Time__utcloc._utcLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L91"
        if (_l == ((go.Go.setRef(go._internal.time.Time__localloc._localLoc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L92"
            go._internal.time.Time__localonce._localOnce.do_(go._internal.time.Time__initlocal._initLocal);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L94"
        return _l;
    }
}
