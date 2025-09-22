package go._internal.math.bits;
function div32(_hi:go.GoUInt32, _lo:go.GoUInt32, _y:go.GoUInt32):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } {
        var _quo = (0 : go.GoUInt32), _rem = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L506"
        if (((_y != (0u32 : go.GoUInt32)) && (_y <= _hi : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L507"
            throw ({
                final __t__ = go._internal.math.bits.Bits__overflowerror._overflowError;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        var _z = (((_hi : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) | (_lo : go.GoUInt64) : go.GoUInt64);
        {
            final __tmp__0 = ((_z / (_y : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
            final __tmp__1 = ((_z % (_y : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
            _quo = @:binopAssign __tmp__0;
            _rem = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L511"
        return { _0 : _quo, _1 : _rem };
    }
