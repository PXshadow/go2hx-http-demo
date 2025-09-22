package go._internal.internal.itoa;
function itoa(_val:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L11"
        if ((_val < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L12"
            return (("-" : go.GoString) + go._internal.internal.itoa.Itoa_uitoa.uitoa((-_val : go.GoUInt))?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/itoa/itoa.go#L14"
        return go._internal.internal.itoa.Itoa_uitoa.uitoa((_val : go.GoUInt))?.__copy__();
    }
