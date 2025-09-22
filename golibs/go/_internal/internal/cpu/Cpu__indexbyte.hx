package go._internal.internal.cpu;
function _indexByte(_s:go.GoString, _c:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L216"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L217"
                if (_s[(_i : go.GoInt)] == (_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L218"
                    return _i;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L221"
        return (-1 : go.GoInt);
    }
