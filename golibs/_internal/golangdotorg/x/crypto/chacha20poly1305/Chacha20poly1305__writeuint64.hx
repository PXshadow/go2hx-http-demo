package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
function _writeUint64(_p:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC>, _n:go.GoInt):Void {
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L26"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint64((_buf.__slice__(0) : go.Slice<go.GoUInt8>), (_n : go.GoUInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L27"
        _p.write((_buf.__slice__(0) : go.Slice<go.GoUInt8>));
    }
