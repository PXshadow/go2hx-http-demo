package go._internal.crypto;
import go._internal.strconv.Strconv;
@:keep class Signer_static_extension {
    @:interfacetypeffun
    static public function sign(t:go._internal.crypto.Crypto_signer.Signer, _rand:go._internal.io.Io_reader.Reader, _digest:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_signeropts.SignerOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return t.sign(_rand, _digest, _opts);
    @:interfacetypeffun
    static public function public_(t:go._internal.crypto.Crypto_signer.Signer):go._internal.crypto.Crypto_publickey.PublicKey return t.public_();
}
