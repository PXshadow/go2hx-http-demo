package go._internal.crypto;
import go._internal.strconv.Strconv;
@:interface typedef Decrypter = go.StructType & {
    /**
        * Public returns the public key corresponding to the opaque,
        * private key.
        
        
    **/
    @:interfacetypeffun
    public dynamic function public_():go._internal.crypto.Crypto_publickey.PublicKey;
    /**
        * Decrypt decrypts msg. The opts argument should be appropriate for
        * the primitive used. See the documentation in each implementation for
        * details.
        
        
    **/
    @:interfacetypeffun
    public dynamic function decrypt(_rand:go._internal.io.Io_reader.Reader, _msg:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_decrypteropts.DecrypterOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
};
