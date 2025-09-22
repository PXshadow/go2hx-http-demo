package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function _getBuffer():go.Ref<go.Slice<go.GoUInt8>> {
        var _p = (go.Go.typeAssert(go._internal.log.Log__bufferpool._bufferPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>);
        @:_1 (_p : go.Slice<go.GoUInt8>).__setData__((((_p : go.Slice<go.GoUInt8>)).__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L171"
        return _p;
    }
