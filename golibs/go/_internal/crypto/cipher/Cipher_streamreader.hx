package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:structInit @:using(go._internal.crypto.cipher.Cipher_streamreader_static_extension.StreamReader_static_extension) @:using(go._internal.crypto.cipher.Cipher_streamreader_static_extension.StreamReader_static_extension) class StreamReader {
    public var s : go._internal.crypto.cipher.Cipher_stream.Stream = (null : go._internal.crypto.cipher.Cipher_stream.Stream);
    public var r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public function new(?s:go._internal.crypto.cipher.Cipher_stream.Stream, ?r:go._internal.io.Io_reader.Reader) {
        if (s != null) this.s = s;
        if (r != null) this.r = r;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "s", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_streamdotstream.__type__godot_internaldotcryptodotcipherdotCipher_streamdotStream }, optional : false }, { name : "r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }])));
    public function __copy__() {
        return new StreamReader(s, r);
    }
}
