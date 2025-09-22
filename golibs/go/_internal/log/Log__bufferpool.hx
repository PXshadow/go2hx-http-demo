package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
var _bufferPool : go._internal.sync.Sync_pool.Pool = ({ new_ : function():go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L166"
        return new go.AnyInterface((go.Go.setRef((null : go.Slice<go.GoUInt8>), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })));
    } } : go._internal.sync.Sync_pool.Pool);
