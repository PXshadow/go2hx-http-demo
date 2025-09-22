package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.StreamReader_asInterface) class StreamReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go._internal.crypto.cipher.Cipher_streamreader.StreamReader, _dst:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go._internal.crypto.cipher.Cipher_streamreader.StreamReader = _r?.__copy__();
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {
            var __tmp__ = _r.r.read(_dst);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L21"
        _r.s.xORKeyStream((_dst.__slice__(0, _n) : go.Slice<go.GoUInt8>), (_dst.__slice__(0, _n) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L22"
        return { _0 : _n, _1 : _err };
    }
}
