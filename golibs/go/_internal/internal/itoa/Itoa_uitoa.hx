package go._internal.internal.itoa;
function uitoa(_val:go.GoUInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L19"
        if (_val == ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L20"
            return ("0" : go.GoString);
        };
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(20, 20).__setNumber32__();
        var _i = (19 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L24"
        while ((_val >= (10u32 : go.GoUInt) : Bool)) {
            var _q = (_val / (10u32 : go.GoUInt) : go.GoUInt);
            _buf[(_i : go.GoInt)] = ((((48u32 : go.GoUInt) + _val : go.GoUInt) - (_q * (10u32 : go.GoUInt) : go.GoUInt) : go.GoUInt) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L27"
            _i--;
            _val = _q;
        };
        _buf[(_i : go.GoInt)] = (((48u32 : go.GoUInt) + _val : go.GoUInt) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L32"
        return ((_buf.__slice__(_i) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
