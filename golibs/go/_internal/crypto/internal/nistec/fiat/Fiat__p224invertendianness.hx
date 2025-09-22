package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p224InvertEndianness(_v:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L131"
        {
            var _i = (0 : go.GoInt);
            while ((_i < ((_v.length) / (2 : go.GoInt) : go.GoInt) : Bool)) {
                {
                    final __tmp__0 = _v[(((_v.length) - (1 : go.GoInt) : go.GoInt) - _i : go.GoInt)];
                    final __tmp__1 = _v[(_i : go.GoInt)];
                    final __tmp__2 = _v;
                    final __tmp__3 = (_i : go.GoInt);
                    final __tmp__4 = _v;
                    final __tmp__5 = (((_v.length) - (1 : go.GoInt) : go.GoInt) - _i : go.GoInt);
                    __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                    __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
                };
                _i++;
            };
        };
    }
