package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class Block_static_extension {
    @:interfacetypeffun
    static public function decrypt(t:go._internal.crypto.cipher.Cipher_block.Block, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void t.decrypt(_dst, _src);
    @:interfacetypeffun
    static public function encrypt(t:go._internal.crypto.cipher.Cipher_block.Block, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void t.encrypt(_dst, _src);
    @:interfacetypeffun
    static public function blockSize(t:go._internal.crypto.cipher.Cipher_block.Block):go.GoInt return t.blockSize();
}
