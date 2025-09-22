package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function size(_v:go.AnyInterface):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L467"
        return go._internal.encoding.binary.Binary__datasize._dataSize(go._internal.reflect.Reflect_indirect.indirect(go._internal.reflect.Reflect_valueof.valueOf(_v)?.__copy__())?.__copy__());
    }
