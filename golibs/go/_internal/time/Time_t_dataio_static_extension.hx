package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.T_dataIO_asInterface) class T_dataIO_static_extension {
    @:keep
    @:tdfield
    static public function _rest( _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO> = _d;
        var _r = (@:checkr _d ?? throw "null pointer dereference")._p;
        (@:checkr _d ?? throw "null pointer dereference")._p = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L97"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _byte( _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO>):{ var _0 : go.GoUInt8; var _1 : Bool; } {
        @:recv var _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO> = _d;
        var _n = (0 : go.GoUInt8), _ok = false;
        var _p = _d._read((1 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L86"
        if (((_p.length) < (1 : go.GoInt) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._error = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L88"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : Bool; } = { _0 : (0 : go.GoUInt8), _1 : false };
                _n = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L90"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : Bool; } = { _0 : _p[(0 : go.GoInt)], _1 : true };
            _n = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _big8( _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO>):{ var _0 : go.GoUInt64; var _1 : Bool; } {
        @:recv var _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO> = _d;
        var _n = (0 : go.GoUInt64), _ok = false;
        var __tmp__ = _d._big4(), _n1:go.GoUInt32 = __tmp__._0, _ok1:Bool = __tmp__._1;
        var __tmp__ = _d._big4(), _n2:go.GoUInt32 = __tmp__._0, _ok2:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L77"
        if ((!_ok1 || !_ok2 : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._error = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L79"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : (0i64 : go.GoUInt64), _1 : false };
                _n = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L81"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : ((((_n1 : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64)) | (_n2 : go.GoUInt64) : go.GoUInt64), _1 : true };
            _n = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _big4( _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO>):{ var _0 : go.GoUInt32; var _1 : Bool; } {
        @:recv var _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO> = _d;
        var _n = (0 : go.GoUInt32), _ok = false;
        var _p = _d._read((4 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L67"
        if (((_p.length) < (4 : go.GoInt) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._error = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L69"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : Bool; } = { _0 : (0u32 : go.GoUInt32), _1 : false };
                _n = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L71"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : Bool; } = { _0 : ((((_p[(3 : go.GoInt)] : go.GoUInt32) | ((_p[(2 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(1 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_p[(0 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32), _1 : true };
            _n = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _read( _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.time.Time_t_dataio.T_dataIO> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L55"
        if ((((@:checkr _d ?? throw "null pointer dereference")._p.length) < _n : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._p = (null : go.Slice<go.GoUInt8>);
            (@:checkr _d ?? throw "null pointer dereference")._error = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L58"
            return (null : go.Slice<go.GoUInt8>);
        };
        var _p = ((@:checkr _d ?? throw "null pointer dereference")._p.__slice__((0 : go.GoInt), _n) : go.Slice<go.GoUInt8>);
        (@:checkr _d ?? throw "null pointer dereference")._p = ((@:checkr _d ?? throw "null pointer dereference")._p.__slice__(_n) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L62"
        return _p;
    }
}
