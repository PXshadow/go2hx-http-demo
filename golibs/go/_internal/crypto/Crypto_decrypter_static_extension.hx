package go._internal.crypto;
import go._internal.strconv.Strconv;
@:keep class Decrypter_static_extension {
    @:interfacetypeffun
    static public function decrypt(t:go._internal.crypto.Crypto_decrypter.Decrypter, _rand:go._internal.io.Io_reader.Reader, _msg:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_decrypteropts.DecrypterOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return t.decrypt(_rand, _msg, _opts);
    @:interfacetypeffun
    static public function public_(t:go._internal.crypto.Crypto_decrypter.Decrypter):go._internal.crypto.Crypto_publickey.PublicKey return t.public_();
}
