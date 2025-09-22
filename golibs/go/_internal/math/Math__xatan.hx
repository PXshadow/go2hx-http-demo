package go._internal.math;
import go._internal.math.bits.Bits;
function _xatan(_x:go.GoFloat64):go.GoFloat64 {
        {};
        var _z = (_x * _x : go.GoFloat64);
        _z = ((_z * (((((((((((((-0.8750608600031904 : go.GoFloat64) * _z : go.GoFloat64) + (-16.157537187333652 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (-75.00855792314705 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (-122.88666844901361 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (-64.85021904942025 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) / ((((((((((((((_z + (24.858464901423062 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (165.02700983169885 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (432.88106049129027 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (485.3903996359137 : go.GoFloat64) : go.GoFloat64)) * _z : go.GoFloat64) + (194.5506571482614 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        _z = ((_x * _z : go.GoFloat64) + _x : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L71"
        return _z;
    }
