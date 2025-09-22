package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _appendInt(_b:go.Slice<go.GoUInt8>, _x:go.GoInt, _width:go.GoInt):go.Slice<go.GoUInt8> {
        var _u = (_x : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L401"
        if ((_x < (0 : go.GoInt) : Bool)) {
            _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _u = (-_x : go.GoUInt);
        };
        var _utod = (function(_u:go.GoUInt):go.GoUInt8 {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L407"
            return ((48 : go.GoUInt8) + (_u : go.GoUInt8) : go.GoUInt8);
        } : go.GoUInt -> go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L408"
        if (((_width == (2 : go.GoInt)) && (_u < (100u32 : go.GoUInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L410"
            return (_b.__append__(_utod((_u / (10u32 : go.GoUInt) : go.GoUInt)), _utod((_u % (10u32 : go.GoUInt) : go.GoUInt))) : go.Slice<go.GoUInt8>);
        } else if (((_width == (4 : go.GoInt)) && (_u < (10000u32 : go.GoUInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L412"
            return (_b.__append__(_utod((_u / (1000u32 : go.GoUInt) : go.GoUInt)), _utod(((_u / (100u32 : go.GoUInt) : go.GoUInt) % (10u32 : go.GoUInt) : go.GoUInt)), _utod(((_u / (10u32 : go.GoUInt) : go.GoUInt) % (10u32 : go.GoUInt) : go.GoUInt)), _utod((_u % (10u32 : go.GoUInt) : go.GoUInt))) : go.Slice<go.GoUInt8>);
        };
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L417"
        if (_u == ((0u32 : go.GoUInt))) {
            _n = (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L420"
        {
            var _u2 = (_u : go.GoUInt);
            while ((_u2 > (0u32 : go.GoUInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L421"
                _n++;
                _u2 = (_u2 / ((10u32 : go.GoUInt)) : go.GoUInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L425"
        {
            var _pad = (_width - _n : go.GoInt);
            while ((_pad > (0 : go.GoInt) : Bool)) {
                _b = (_b.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _pad--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L430"
        if ((((_b.length) + _n : go.GoInt) <= _b.capacity : Bool)) {
            _b = (_b.__slice__(0, ((_b.length) + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
        } else {
            _b = (_b.__append__(...((new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        var _i = ((_b.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L438"
        while (((_u >= (10u32 : go.GoUInt) : Bool) && (_i > (0 : go.GoInt) : Bool) : Bool)) {
            var _q = (_u / (10u32 : go.GoUInt) : go.GoUInt);
            _b[(_i : go.GoInt)] = _utod((_u - (_q * (10u32 : go.GoUInt) : go.GoUInt) : go.GoUInt));
            _u = _q;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L442"
            _i--;
        };
        _b[(_i : go.GoInt)] = _utod(_u);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L445"
        return _b;
    }
