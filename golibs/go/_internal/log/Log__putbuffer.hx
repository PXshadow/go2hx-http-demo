package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function _putBuffer(_p:go.Ref<go.Slice<go.GoUInt8>>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L181"
        if (((_p : go.Slice<go.GoUInt8>).capacity > (65536 : go.GoInt) : Bool)) {
            @:_1 (_p : go.Slice<go.GoUInt8>).__setData__((null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L184"
        go._internal.log.Log__bufferpool._bufferPool.put(new go.AnyInterface(_p, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }))));
    }
