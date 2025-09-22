package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:structInit @:using(go._internal.crypto.cipher.Cipher_streamwriter_static_extension.StreamWriter_static_extension) @:using(go._internal.crypto.cipher.Cipher_streamwriter_static_extension.StreamWriter_static_extension) class StreamWriter {
    public var s : go._internal.crypto.cipher.Cipher_stream.Stream = (null : go._internal.crypto.cipher.Cipher_stream.Stream);
    public var w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var err : go.Error = (null : go.Error);
    public function new(?s:go._internal.crypto.cipher.Cipher_stream.Stream, ?w:go._internal.io.Io_writer.Writer, ?err:go.Error) {
        if (s != null) this.s = s;
        if (w != null) this.w = w;
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "s", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_streamdotstream.__type__godot_internaldotcryptodotcipherdotCipher_streamdotStream }, optional : false }, { name : "w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new StreamWriter(s, w, err);
    }
}
