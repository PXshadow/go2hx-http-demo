package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function _itoa(_buf:go.Ref<go.Slice<go.GoUInt8>>, _i:go.GoInt, _wid:go.GoInt):Void {
        var _b:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(20, 20).__setNumber32__();
        var _bp = (19 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L97"
        while (((_i >= (10 : go.GoInt) : Bool) || (_wid > (1 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L98"
            _wid--;
            var _q = (_i / (10 : go.GoInt) : go.GoInt);
            _b[(_bp : go.GoInt)] = ((((48 : go.GoInt) + _i : go.GoInt) - (_q * (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L101"
            _bp--;
            _i = _q;
        };
        _b[(_bp : go.GoInt)] = (((48 : go.GoInt) + _i : go.GoInt) : go.GoUInt8);
        @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__(...((_b.__slice__(_bp) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>));
    }
