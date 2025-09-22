package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _tzsetOffset(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } {
        var _offset = (0 : go.GoInt), _rest = ("" : go.GoString), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L399"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L400"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _offset = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L403"
        if (_s[(0 : go.GoInt)] == ((43 : go.GoUInt8))) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        } else if (_s[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            _neg = true;
        };
        var _hours:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum(_s?.__copy__(), (0 : go.GoInt), (168 : go.GoInt));
            _hours = @:tmpset0 __tmp__._0;
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L414"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L415"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _offset = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var _off = (_hours * (3600 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L418"
        if (((_s.length == (0 : go.GoInt)) || (_s[(0 : go.GoInt)] != (58 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L419"
            if (_neg) {
                _off = -_off;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L422"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : _off, _1 : _s?.__copy__(), _2 : true };
                _offset = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var _mins:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), (0 : go.GoInt), (59 : go.GoInt));
            _mins = @:tmpset0 __tmp__._0;
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L427"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L428"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _offset = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        _off = (_off + ((_mins * (60 : go.GoInt) : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L431"
        if (((_s.length == (0 : go.GoInt)) || (_s[(0 : go.GoInt)] != (58 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L432"
            if (_neg) {
                _off = -_off;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L435"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : _off, _1 : _s?.__copy__(), _2 : true };
                _offset = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var _secs:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), (0 : go.GoInt), (59 : go.GoInt));
            _secs = @:tmpset0 __tmp__._0;
            _s = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L440"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L441"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _offset = __tmp__._0;
                _rest = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        _off = (_off + (_secs) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L445"
        if (_neg) {
            _off = -_off;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L448"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } = { _0 : _off, _1 : _s?.__copy__(), _2 : true };
            _offset = __tmp__._0;
            _rest = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }
