package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function loadLocationFromTZData(_name:go.GoString, _data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } {
        var _d = (new go._internal.time.Time_t_dataio.T_dataIO(_data, false) : go._internal.time.Time_t_dataio.T_dataIO);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L120"
        {
            var _magic = _d._read((4 : go.GoInt));
            if ((_magic : go.GoString) != (("TZif" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L121"
                return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
            };
        };
        var _version:go.GoInt = (0 : go.GoInt);
        var _p:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L127"
        {
            _p = _d._read((16 : go.GoInt));
            if ((_p.length) != ((16 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L128"
                return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L130"
                {
                    final __value__ = _p[(0 : go.GoInt)];
                    if (__value__ == ((0 : go.GoUInt8))) {
                        _version = (1 : go.GoInt);
                    } else if (__value__ == ((50 : go.GoUInt8))) {
                        _version = (2 : go.GoInt);
                    } else if (__value__ == ((51 : go.GoUInt8))) {
                        _version = (3 : go.GoInt);
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L138"
                        return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                    };
                };
            };
        };
        {};
        var _n:go.GoArray<go.GoInt> = new go.GoArray<go.GoInt>(6, 6).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L158"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (6 : go.GoInt) : Bool)) {
                var __tmp__ = _d._big4(), _nn:go.GoUInt32 = __tmp__._0, _ok:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L160"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L161"
                    return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L163"
                if (((_nn : go.GoInt) : go.GoUInt32) != (_nn)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L164"
                    return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                };
_n[(_i : go.GoInt)] = (_nn : go.GoInt);
                _i++;
            };
        };
        var _is64 = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L175"
        if ((_version > (1 : go.GoInt) : Bool)) {
            var _skip = (((((((_n[(3 : go.GoInt)] * (4 : go.GoInt) : go.GoInt) + _n[(3 : go.GoInt)] : go.GoInt) + (_n[(4 : go.GoInt)] * (6 : go.GoInt) : go.GoInt) : go.GoInt) + _n[(5 : go.GoInt)] : go.GoInt) + (_n[(2 : go.GoInt)] * (8 : go.GoInt) : go.GoInt) : go.GoInt) + _n[(1 : go.GoInt)] : go.GoInt) + _n[(0 : go.GoInt)] : go.GoInt);
            _skip = (_skip + ((20 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L186"
            _d._read(_skip);
            _is64 = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L191"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (6 : go.GoInt) : Bool)) {
                    var __tmp__ = _d._big4(), _nn:go.GoUInt32 = __tmp__._0, _ok:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L193"
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L194"
                        return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L196"
                    if (((_nn : go.GoInt) : go.GoUInt32) != (_nn)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L197"
                        return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                    };
_n[(_i : go.GoInt)] = (_nn : go.GoInt);
                    _i++;
                };
            };
        };
        var _size = (4 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L204"
        if (_is64) {
            _size = (8 : go.GoInt);
        };
        var _txtimes = (new go._internal.time.Time_t_dataio.T_dataIO(_d._read((_n[(3 : go.GoInt)] * _size : go.GoInt)), false) : go._internal.time.Time_t_dataio.T_dataIO);
        var _txzones = _d._read(_n[(3 : go.GoInt)]);
        var _zonedata = (new go._internal.time.Time_t_dataio.T_dataIO(_d._read((_n[(4 : go.GoInt)] * (6 : go.GoInt) : go.GoInt)), false) : go._internal.time.Time_t_dataio.T_dataIO);
        var _abbrev = _d._read(_n[(5 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L221"
        _d._read((_n[(2 : go.GoInt)] * ((_size + (4 : go.GoInt) : go.GoInt)) : go.GoInt));
        var _isstd = _d._read(_n[(1 : go.GoInt)]);
        var _isutc = _d._read(_n[(0 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L231"
        if (_d._error) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L232"
            return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
        };
        var _extend:go.GoString = ("" : go.GoString);
        var _rest = _d._rest();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L237"
        if (((((_rest.length) > (2 : go.GoInt) : Bool) && _rest[(0 : go.GoInt)] == ((10 : go.GoUInt8)) : Bool) && (_rest[((_rest.length) - (1 : go.GoInt) : go.GoInt)] == (10 : go.GoUInt8)) : Bool)) {
            _extend = ((_rest.__slice__((1 : go.GoInt), ((_rest.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
        };
        var _nzone = (_n[(4 : go.GoInt)] : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L245"
        if (_nzone == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L248"
            return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
        };
        var _zones = (new go.Slice<go._internal.time.Time_t_zone.T_zone>((_nzone : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_nzone : go.GoInt).toBasic() > 0 ? (_nzone : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.time.Time_t_zone.T_zone)]) : go.Slice<go._internal.time.Time_t_zone.T_zone>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L251"
        if (_zones != null) for (_i => _ in _zones) {
            var _ok:Bool = false;
            var _n:go.GoUInt32 = (0 : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L254"
            {
                {
                    var __tmp__ = _zonedata._big4();
                    _n = @:tmpset0 __tmp__._0;
                    _ok = @:tmpset0 __tmp__._1;
                };
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L255"
                    return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L257"
            if (((_n : go.GoInt) : go.GoUInt32) != (_n)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L258"
                return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
            };
            _zones[(_i : go.GoInt)]._offset = ((_n : go.GoInt32) : go.GoInt);
            var _b:go.GoUInt8 = (0 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L262"
            {
                {
                    var __tmp__ = _zonedata._byte();
                    _b = @:tmpset0 __tmp__._0;
                    _ok = @:tmpset0 __tmp__._1;
                };
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L263"
                    return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                };
            };
            _zones[(_i : go.GoInt)]._isDST = _b != ((0 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L266"
            {
                {
                    var __tmp__ = _zonedata._byte();
                    _b = @:tmpset0 __tmp__._0;
                    _ok = @:tmpset0 __tmp__._1;
                };
                if ((!_ok || ((_b : go.GoInt) >= (_abbrev.length) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L267"
                    return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                };
            };
            _zones[(_i : go.GoInt)]._name = go._internal.time.Time__bytestring._byteString((_abbrev.__slice__(_b) : go.Slice<go.GoUInt8>))?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L270"
            if (((false && ((_name.length) > (8 : go.GoInt) : Bool) : Bool) && ((((_name.__slice__(0, (8 : go.GoInt)) : go.GoString) == ("Etc/GMT+" : go.GoString)) || ((_name.__slice__(0, (8 : go.GoInt)) : go.GoString) == ("Etc/GMT-" : go.GoString)) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L273"
                if (_name != (("Etc/GMT+0" : go.GoString))) {
                    _zones[(_i : go.GoInt)]._name = (_name.__slice__((4 : go.GoInt)) : go.GoString)?.__copy__();
                };
            };
        };
        var _tx = (new go.Slice<go._internal.time.Time_t_zonetrans.T_zoneTrans>((_n[(3 : go.GoInt)] : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_n[(3 : go.GoInt)] : go.GoInt).toBasic() > 0 ? (_n[(3 : go.GoInt)] : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.time.Time_t_zonetrans.T_zoneTrans)]) : go.Slice<go._internal.time.Time_t_zonetrans.T_zoneTrans>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L282"
        if (_tx != null) for (_i => _ in _tx) {
            var _n:go.GoInt64 = (0 : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L284"
            if (!_is64) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L285"
                {
                    var __tmp__ = _txtimes._big4(), _n4:go.GoUInt32 = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L286"
                        return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                    } else {
                        _n = ((_n4 : go.GoInt32) : go.GoInt64);
                    };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L291"
                {
                    var __tmp__ = _txtimes._big8(), _n8:go.GoUInt64 = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L292"
                        return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
                    } else {
                        _n = (_n8 : go.GoInt64);
                    };
                };
            };
            _tx[(_i : go.GoInt)]._when = _n;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L298"
            if (((_txzones[(_i : go.GoInt)] : go.GoInt) >= (_zones.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L299"
                return { _0 : null, _1 : go._internal.time.Time__errbaddata._errBadData };
            };
            _tx[(_i : go.GoInt)]._index = _txzones[(_i : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L302"
            if ((_i < (_isstd.length) : Bool)) {
                _tx[(_i : go.GoInt)]._isstd = _isstd[(_i : go.GoInt)] != ((0 : go.GoUInt8));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L305"
            if ((_i < (_isutc.length) : Bool)) {
                _tx[(_i : go.GoInt)]._isutc = _isutc[(_i : go.GoInt)] != ((0 : go.GoUInt8));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L310"
        if ((_tx.length) == ((0 : go.GoInt))) {
            _tx = (_tx.__append__(({ _when : (-9223372036854775808i64 : go.GoInt64), _index : (0 : go.GoUInt8) } : go._internal.time.Time_t_zonetrans.T_zoneTrans)) : go.Slice<go._internal.time.Time_t_zonetrans.T_zoneTrans>);
        };
        var _l = (go.Go.setRef(({ _zone : _zones, _tx : _tx, _name : _name?.__copy__(), _extend : _extend?.__copy__() } : go._internal.time.Time_location.Location), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>);
        var __tmp__ = go._internal.time.Time__now._now(), _sec:go.GoInt64 = __tmp__._0, __1:go.GoInt32 = __tmp__._1, __2:go.GoInt64 = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L322"
        if (_tx != null) for (_i => _ in _tx) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L323"
            if (((_tx[(_i : go.GoInt)]._when <= _sec : Bool) && ((((_i + (1 : go.GoInt) : go.GoInt) == (_tx.length)) || (_sec < _tx[(_i + (1 : go.GoInt) : go.GoInt)]._when : Bool) : Bool)) : Bool)) {
                (@:checkr _l ?? throw "null pointer dereference")._cacheStart = _tx[(_i : go.GoInt)]._when;
                (@:checkr _l ?? throw "null pointer dereference")._cacheEnd = (9223372036854775807i64 : go.GoInt64);
                (@:checkr _l ?? throw "null pointer dereference")._cacheZone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(_tx[(_i : go.GoInt)]._index : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L327"
                if (((_i + (1 : go.GoInt) : go.GoInt) < (_tx.length) : Bool)) {
                    (@:checkr _l ?? throw "null pointer dereference")._cacheEnd = _tx[(_i + (1 : go.GoInt) : go.GoInt)]._when;
                } else if ((@:checkr _l ?? throw "null pointer dereference")._extend != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L332"
                    {
                        var __tmp__ = go._internal.time.Time__tzset._tzset((@:checkr _l ?? throw "null pointer dereference")._extend?.__copy__(), (@:checkr _l ?? throw "null pointer dereference")._cacheStart, _sec), _name:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, _estart:go.GoInt64 = __tmp__._2, _eend:go.GoInt64 = __tmp__._3, _isDST:Bool = __tmp__._4, _ok:Bool = __tmp__._5;
                        if (_ok) {
                            (@:checkr _l ?? throw "null pointer dereference")._cacheStart = _estart;
                            (@:checkr _l ?? throw "null pointer dereference")._cacheEnd = _eend;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L336"
                            {
                                var _zoneIdx = (go._internal.time.Time__findzone._findZone((@:checkr _l ?? throw "null pointer dereference")._zone, _name?.__copy__(), _offset, _isDST) : go.GoInt);
                                if (_zoneIdx != ((-1 : go.GoInt))) {
                                    (@:checkr _l ?? throw "null pointer dereference")._cacheZone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(_zoneIdx : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
                                } else {
                                    (@:checkr _l ?? throw "null pointer dereference")._cacheZone = (go.Go.setRef(({ _name : _name?.__copy__(), _offset : _offset, _isDST : _isDST } : go._internal.time.Time_t_zone.T_zone), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
                                };
                            };
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L347"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L351"
        return { _0 : _l, _1 : (null : go.Error) };
    }
