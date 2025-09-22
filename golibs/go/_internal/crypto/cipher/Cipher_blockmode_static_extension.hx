package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class BlockMode_static_extension {
    @:interfacetypeffun
    static public function cryptBlocks(t:go._internal.crypto.cipher.Cipher_blockmode.BlockMode, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void t.cryptBlocks(_dst, _src);
    @:interfacetypeffun
    static public function blockSize(t:go._internal.crypto.cipher.Cipher_blockmode.BlockMode):go.GoInt return t.blockSize();
}
