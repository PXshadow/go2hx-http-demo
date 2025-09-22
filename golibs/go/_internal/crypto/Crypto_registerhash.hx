package go._internal.crypto;
import go._internal.strconv.Strconv;
function registerHash(_h:go._internal.crypto.Crypto_hash.Hash, _f:() -> go._internal.hash.Hash_hash.Hash):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L146"
        if ((_h >= (20u32 : go._internal.crypto.Crypto_hash.Hash) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/crypto.go#L147"
            throw new go.AnyInterface(("crypto: RegisterHash of unknown hash function" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        go._internal.crypto.Crypto__hashes._hashes[(_h : go.GoInt)] = _f;
    }
