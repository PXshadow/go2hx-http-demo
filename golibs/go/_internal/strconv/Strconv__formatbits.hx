package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _formatBits(_dst:go.Slice<go.GoUInt8>, _u:go.GoUInt64, _base:go.GoInt, _neg:Bool, _append_:Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoString; } {
        var _d = (null : go.Slice<go.GoUInt8>), _s = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L89"
        if (((_base < (2 : go.GoInt) : Bool) || (_base > ((("0123456789abcdefghijklmnopqrstuvwxyz" : go.GoString) : go.GoString).length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L90"
            throw new go.AnyInterface(("strconv: illegal AppendInt/FormatInt base" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _a:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(65, 65).__setNumber32__();
        var _i = (_a.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L97"
        if (_neg) {
            _u = -_u;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L104"
        if (_base == ((10 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L108"
            if (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L110"
                while ((_u >= (1000000000i64 : go.GoUInt64) : Bool)) {
                    var _q = (_u / (1000000000i64 : go.GoUInt64) : go.GoUInt64);
                    var _us = ((_u - (_q * (1000000000i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L116"
                    {
                        var _j = (4 : go.GoInt);
                        while ((_j > (0 : go.GoInt) : Bool)) {
                            var _is = ((_us % (100u32 : go.GoUInt) : go.GoUInt) * (2u32 : go.GoUInt) : go.GoUInt);
_us = (_us / ((100u32 : go.GoUInt)) : go.GoUInt);
_i = (_i - ((2 : go.GoInt)) : go.GoInt);
_a[(_i + (1 : go.GoInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((_is + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)];
_a[(_i + (0 : go.GoInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((_is + (0u32 : go.GoUInt) : go.GoUInt) : go.GoInt)];
                            _j--;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L126"
                    _i--;
                    _a[(_i : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[(((_us * (2u32 : go.GoUInt) : go.GoUInt) + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)];
                    _u = _q;
                };
            };
            var _us = (_u : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L136"
            while ((_us >= (100u32 : go.GoUInt) : Bool)) {
                var _is = ((_us % (100u32 : go.GoUInt) : go.GoUInt) * (2u32 : go.GoUInt) : go.GoUInt);
                _us = (_us / ((100u32 : go.GoUInt)) : go.GoUInt);
                _i = (_i - ((2 : go.GoInt)) : go.GoInt);
                _a[(_i + (1 : go.GoInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((_is + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)];
                _a[(_i + (0 : go.GoInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((_is + (0u32 : go.GoUInt) : go.GoUInt) : go.GoInt)];
            };
            var _is = (_us * (2u32 : go.GoUInt) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L146"
            _i--;
            _a[(_i : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((_is + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L148"
            if ((_us >= (10u32 : go.GoUInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L149"
                _i--;
                _a[(_i : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[(_is : go.GoInt)];
            };
        } else if (go._internal.strconv.Strconv__ispoweroftwo._isPowerOfTwo(_base)) {
            var _shift = ((go._internal.math.bits.Bits_trailingzeros.trailingZeros((_base : go.GoUInt)) : go.GoUInt) & (7u32 : go.GoUInt) : go.GoUInt);
            var _b = (_base : go.GoUInt64);
            var _m = ((_base : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L164"
            while ((_u >= _b : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L165"
                _i--;
                _a[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyz" : go.GoString)[(((_u : go.GoUInt) & _m : go.GoUInt) : go.GoInt)];
                _u = (_u >> (_shift) : go.GoUInt64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L170"
            _i--;
            _a[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyz" : go.GoString)[((_u : go.GoUInt) : go.GoInt)];
        } else {
            var _b = (_base : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L175"
            while ((_u >= _b : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L176"
                _i--;
                var _q = (_u / _b : go.GoUInt64);
                _a[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyz" : go.GoString)[(((_u - (_q * _b : go.GoUInt64) : go.GoUInt64) : go.GoUInt) : go.GoInt)];
                _u = _q;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L185"
            _i--;
            _a[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyz" : go.GoString)[((_u : go.GoUInt) : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L190"
        if (_neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L191"
            _i--;
            _a[(_i : go.GoInt)] = (45 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L195"
        if (_append_) {
            _d = (_dst.__append__(...((_a.__slice__(_i) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L197"
            return { _0 : _d, _1 : _s };
        };
        _s = ((_a.__slice__(_i) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L200"
        return { _0 : _d, _1 : _s };
    }
