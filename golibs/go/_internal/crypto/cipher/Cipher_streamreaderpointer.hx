package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:follow @:using(go._internal.crypto.cipher.Cipher_streamreader_static_extension.StreamReader_static_extension) @:using(go._internal.crypto.cipher.Cipher_streamreaderpointer_static_extension.StreamReaderPointer_static_extension) typedef StreamReaderPointer = go.Pointer<go._internal.crypto.cipher.Cipher_streamreader.StreamReader>;
