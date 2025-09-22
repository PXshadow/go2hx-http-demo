package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function _divisors(_m:go.GoInt, _b:go._internal.math.big.Big_word.Word, _ndigits:go.GoInt, _bb:go._internal.math.big.Big_word.Word):go.Slice<go._internal.math.big.Big_t_divisor.T_divisor> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L461"
        if (((go._internal.math.big.Big__leafsize._leafSize == (0 : go.GoInt)) || (_m <= go._internal.math.big.Big__leafsize._leafSize : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L462"
            return (null : go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>);
        };
        var _k = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L467"
        {
            var _words = (go._internal.math.big.Big__leafsize._leafSize : go.GoInt);
            while (((_words < (_m >> (1i64 : go.GoUInt64) : go.GoInt) : Bool) && (_k < (go._internal.math.big.Big__cachebase10._cacheBase10._table.length) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L468"
                _k++;
                _words = (_words << ((1i64 : go.GoUInt64)) : go.GoInt);
            };
        };
        var _table:go.Slice<go._internal.math.big.Big_t_divisor.T_divisor> = (null : go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L473"
        if (_b == ((10u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L474"
            go._internal.math.big.Big__cachebase10._cacheBase10.lock();
            _table = (go._internal.math.big.Big__cachebase10._cacheBase10._table.__slice__((0 : go.GoInt), _k) : go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>);
        } else {
            _table = (new go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>((_k : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_k : go.GoInt).toBasic() > 0 ? (_k : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.math.big.Big_t_divisor.T_divisor)]) : go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L481"
        if (_table[(_k - (1 : go.GoInt) : go.GoInt)]._ndigits == ((0 : go.GoInt))) {
            var _larger:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L484"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _k : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L485"
                    if (_table[(_i : go.GoInt)]._ndigits == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L486"
                        if (_i == ((0 : go.GoInt))) {
                            _table[(0 : go.GoInt)]._bbb = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._expWW(_bb, (go._internal.math.big.Big__leafsize._leafSize : go._internal.math.big.Big_word.Word));
                            _table[(0 : go.GoInt)]._ndigits = (_ndigits * go._internal.math.big.Big__leafsize._leafSize : go.GoInt);
                        } else {
                            _table[(_i : go.GoInt)]._bbb = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sqr(_table[(_i - (1 : go.GoInt) : go.GoInt)]._bbb);
                            _table[(_i : go.GoInt)]._ndigits = ((2 : go.GoInt) * _table[(_i - (1 : go.GoInt) : go.GoInt)]._ndigits : go.GoInt);
                        };
                        _larger = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._set(_table[(_i : go.GoInt)]._bbb);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L496"
                        while (go._internal.math.big.Big__muladdvww._mulAddVWW(_larger, _larger, _b, (0u32 : go._internal.math.big.Big_word.Word)) == ((0u32 : go._internal.math.big.Big_word.Word))) {
                            _table[(_i : go.GoInt)]._bbb = _table[(_i : go.GoInt)]._bbb._set(_larger);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L498"
                            _table[(_i : go.GoInt)]._ndigits++;
                        };
                        _table[(_i : go.GoInt)]._nbits = _table[(_i : go.GoInt)]._bbb._bitLen();
                    };
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L506"
        if (_b == ((10u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L507"
            go._internal.math.big.Big__cachebase10._cacheBase10.unlock();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L510"
        return _table;
    }
