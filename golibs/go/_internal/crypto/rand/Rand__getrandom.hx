package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
function _getRandom(_b:go.Slice<go.GoUInt8>):go.Error {
        var _a = (go._internal.crypto.rand.Rand__uint8array._uint8Array.new_(new go.AnyInterface((_b.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__() : go._internal.syscall.js.Js_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand_js.go#L39"
        go._internal.crypto.rand.Rand__jscrypto._jsCrypto.call(("getRandomValues" : go.GoString), new go.AnyInterface(go.Go.asInterface(_a, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand_js.go#L40"
        go._internal.syscall.js.Js_copybytestogo.copyBytesToGo(_b, _a?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rand/rand_js.go#L41"
        return (null : go.Error);
    }
