package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
private function _parseNanoseconds__tp__0(_value:go.Slice<go.GoUInt8>, _nbytes:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        var _ns = (0 : go.GoInt), _rangeErrString = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1495"
        if (!go._internal.time.Time__commaorperiod._commaOrPeriod(_value[(0 : go.GoInt)])) {
            _err = go._internal.time.Time__errbad._errBad;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1497"
            return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1499"
        if ((_nbytes > (10 : go.GoInt) : Bool)) {
            _value = (_value.__slice__(0, (10 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _nbytes = (10 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1503"
        {
            {
                var __tmp__ = (go._internal.time.Time__atoi._atoi((_value.__slice__((1 : go.GoInt), _nbytes) : go.Slice<go.GoUInt8>)) : { var _0 : go.GoInt; var _1 : go.Error; });
                _ns = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1504"
                return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1506"
        if ((_ns < (0 : go.GoInt) : Bool)) {
            _rangeErrString = ("fractional second" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1508"
            return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
        };
        var _scaleDigits = ((10 : go.GoInt) - _nbytes : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1513"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _scaleDigits : Bool)) {
                _ns = (_ns * ((10 : go.GoInt)) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1516"
        return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
    }
overload inline extern function _parseNanoseconds(_value:go.Slice<go.GoUInt8>, _nbytes:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return _parseNanoseconds__tp__0(_value, _nbytes);
private function _parseNanoseconds__tp__1(_value:go.GoString, _nbytes:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        var _ns = (0 : go.GoInt), _rangeErrString = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1495"
        if (!go._internal.time.Time__commaorperiod._commaOrPeriod(_value[(0 : go.GoInt)])) {
            _err = go._internal.time.Time__errbad._errBad;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1497"
            return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1499"
        if ((_nbytes > (10 : go.GoInt) : Bool)) {
            _value = (_value.__slice__(0, (10 : go.GoInt)) : go.GoString)?.__copy__();
            _nbytes = (10 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1503"
        {
            {
                var __tmp__ = (go._internal.time.Time__atoi._atoi((_value.__slice__((1 : go.GoInt), _nbytes) : go.GoString)?.__copy__()) : { var _0 : go.GoInt; var _1 : go.Error; });
                _ns = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1504"
                return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1506"
        if ((_ns < (0 : go.GoInt) : Bool)) {
            _rangeErrString = ("fractional second" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1508"
            return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
        };
        var _scaleDigits = ((10 : go.GoInt) - _nbytes : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1513"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _scaleDigits : Bool)) {
                _ns = (_ns * ((10 : go.GoInt)) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1516"
        return { _0 : _ns, _1 : _rangeErrString, _2 : _err };
    }
overload inline extern function _parseNanoseconds(_value:go.GoString, _nbytes:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return _parseNanoseconds__tp__1(_value, _nbytes);
