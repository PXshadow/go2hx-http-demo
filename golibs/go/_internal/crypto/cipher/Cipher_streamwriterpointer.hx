package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:follow @:using(go._internal.crypto.cipher.Cipher_streamwriter_static_extension.StreamWriter_static_extension) @:using(go._internal.crypto.cipher.Cipher_streamwriterpointer_static_extension.StreamWriterPointer_static_extension) typedef StreamWriterPointer = go.Pointer<go._internal.crypto.cipher.Cipher_streamwriter.StreamWriter>;
