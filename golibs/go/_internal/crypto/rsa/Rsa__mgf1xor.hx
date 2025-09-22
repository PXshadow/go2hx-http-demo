package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
function _mgf1XOR(_out:go.Slice<go.GoUInt8>, _hash:go._internal.hash.Hash_hash.Hash, _seed:go.Slice<go.GoUInt8>):Void {
        var _counter:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        var _digest:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _done = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L459"
        while ((_done < (_out.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L460"
            _hash.write(_seed);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L461"
            _hash.write((_counter.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>));
            _digest = _hash.sum((_digest.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L463"
            _hash.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L465"
            {
                var _i = (0 : go.GoInt);
                while (((_i < (_digest.length) : Bool) && (_done < (_out.length) : Bool) : Bool)) {
                    _out[(_done : go.GoInt)] = (_out[(_done : go.GoInt)] ^ (_digest[(_i : go.GoInt)]) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L467"
                    _done++;
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L469"
            go._internal.crypto.rsa.Rsa__inccounter._incCounter((go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 4) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        };
    }
