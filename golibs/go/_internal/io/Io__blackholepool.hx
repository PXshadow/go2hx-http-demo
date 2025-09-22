package go._internal.io;
import go._internal.errors.Errors;
var _blackHolePool : go._internal.sync.Sync_pool.Pool = ({ new_ : function():go.AnyInterface {
        var _b = (new go.Slice<go.GoUInt8>((8192 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L650"
        return new go.AnyInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })));
    } } : go._internal.sync.Sync_pool.Pool);
