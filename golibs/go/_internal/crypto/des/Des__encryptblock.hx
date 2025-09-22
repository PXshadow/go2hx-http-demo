package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _encryptBlock(_subkeys:go.Slice<go.GoUInt64>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L40"
        go._internal.crypto.des.Des__cryptblock._cryptBlock(_subkeys, _dst, _src, false);
    }
