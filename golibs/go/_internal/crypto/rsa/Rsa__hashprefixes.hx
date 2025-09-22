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
var _hashPrefixes : go.GoMap<go._internal.crypto.Crypto_hash.Hash, go.Slice<go.GoUInt8>> = ({
        final x = new go.GoMap.GoIntMap<go.Slice<go.GoUInt8>>();
        x.__defaultValue__ = () -> (null : go.Slice<go.GoUInt8>);
        x.set((2u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(18, 18, ...[
(48 : go.GoUInt8),
(32 : go.GoUInt8),
(48 : go.GoUInt8),
(12 : go.GoUInt8),
(6 : go.GoUInt8),
(8 : go.GoUInt8),
(42 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(134 : go.GoUInt8),
(247 : go.GoUInt8),
(13 : go.GoUInt8),
(2 : go.GoUInt8),
(5 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(4 : go.GoUInt8),
(16 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((3u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(15, 15, ...[
(48 : go.GoUInt8),
(33 : go.GoUInt8),
(48 : go.GoUInt8),
(9 : go.GoUInt8),
(6 : go.GoUInt8),
(5 : go.GoUInt8),
(43 : go.GoUInt8),
(14 : go.GoUInt8),
(3 : go.GoUInt8),
(2 : go.GoUInt8),
(26 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(4 : go.GoUInt8),
(20 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((4u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(19, 19, ...[
(48 : go.GoUInt8),
(45 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(4 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(4 : go.GoUInt8),
(28 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((5u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(19, 19, ...[
(48 : go.GoUInt8),
(49 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(1 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(4 : go.GoUInt8),
(32 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((6u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(19, 19, ...[
(48 : go.GoUInt8),
(65 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(2 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(4 : go.GoUInt8),
(48 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((7u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(19, 19, ...[
(48 : go.GoUInt8),
(81 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(3 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(4 : go.GoUInt8),
(64 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((8u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>));
x.set((9u32 : go._internal.crypto.Crypto_hash.Hash), (new go.Slice<go.GoUInt8>(14, 14, ...[
(48 : go.GoUInt8),
(32 : go.GoUInt8),
(48 : go.GoUInt8),
(8 : go.GoUInt8),
(6 : go.GoUInt8),
(6 : go.GoUInt8),
(40 : go.GoUInt8),
(207 : go.GoUInt8),
(6 : go.GoUInt8),
(3 : go.GoUInt8),
(0 : go.GoUInt8),
(49 : go.GoUInt8),
(4 : go.GoUInt8),
(20 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
        x;
    } : go.GoMap<go._internal.crypto.Crypto_hash.Hash, go.Slice<go.GoUInt8>>);
