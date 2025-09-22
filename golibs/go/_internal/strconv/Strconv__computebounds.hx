package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _computeBounds(_mant:go.GoUInt64, _exp:go.GoInt, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; var _2 : go.GoUInt64; var _3 : go.GoInt; } {
        var _lower = (0 : go.GoUInt64), _central = (0 : go.GoUInt64), _upper = (0 : go.GoUInt64), _e2 = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L353"
        if (((_mant != ((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64)) || (_exp == (((@:checkr _flt ?? throw "null pointer dereference")._bias + (1 : go.GoInt) : go.GoInt) - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt)) : Bool)) {
            {
                final __tmp__0 = (((2i64 : go.GoUInt64) * _mant : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64);
                final __tmp__1 = ((2i64 : go.GoUInt64) * _mant : go.GoUInt64);
                final __tmp__2 = (((2i64 : go.GoUInt64) * _mant : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64);
                _lower = @:binopAssign __tmp__0;
                _central = @:binopAssign __tmp__1;
                _upper = @:binopAssign __tmp__2;
            };
            _e2 = (_exp - (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L357"
            return { _0 : _lower, _1 : _central, _2 : _upper, _3 : _e2 };
        } else {
            {
                final __tmp__0 = (((4i64 : go.GoUInt64) * _mant : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64);
                final __tmp__1 = ((4i64 : go.GoUInt64) * _mant : go.GoUInt64);
                final __tmp__2 = (((4i64 : go.GoUInt64) * _mant : go.GoUInt64) + (2i64 : go.GoUInt64) : go.GoUInt64);
                _lower = @:binopAssign __tmp__0;
                _central = @:binopAssign __tmp__1;
                _upper = @:binopAssign __tmp__2;
            };
            _e2 = (_exp - (2 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L362"
            return { _0 : _lower, _1 : _central, _2 : _upper, _3 : _e2 };
        };
    }
