package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class Stream_static_extension {
    @:interfacetypeffun
    static public function xORKeyStream(t:go._internal.crypto.cipher.Cipher_stream.Stream, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void t.xORKeyStream(_dst, _src);
}
