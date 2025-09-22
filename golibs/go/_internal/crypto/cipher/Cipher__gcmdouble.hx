package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _gcmDouble(_x:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>):go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement {
        var _double = ({} : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
        var _msbSet = (((@:checkr _x ?? throw "null pointer dereference")._high & (1i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64)) : Bool);
        _double._high = ((@:checkr _x ?? throw "null pointer dereference")._high >> (1i64 : go.GoUInt64) : go.GoUInt64);
        _double._high = (_double._high | (((@:checkr _x ?? throw "null pointer dereference")._low << (63i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _double._low = ((@:checkr _x ?? throw "null pointer dereference")._low >> (1i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L277"
        if (_msbSet) {
            _double._low = (_double._low ^ ((-2233785415175766016i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L281"
        return _double;
    }
