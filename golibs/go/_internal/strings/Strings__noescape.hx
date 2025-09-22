package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _noescape(_p:go._internal.unsafe.Unsafe.UnsafePointer):go._internal.unsafe.Unsafe.UnsafePointer {
        var _x = ((new go.GoUIntptr(_p) : go.GoUIntptr) : go.GoUIntptr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L31"
        return (new go.AnyInterface((_x ^ (new go.GoUIntptr(0) : go.GoUIntptr) : go.GoUIntptr), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer);
    }
