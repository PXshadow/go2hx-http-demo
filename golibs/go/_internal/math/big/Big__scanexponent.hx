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
function _scanExponent(_r:go._internal.io.Io_bytescanner.ByteScanner, _base2ok:Bool, _sepOk:Bool):{ var _0 : go.GoInt64; var _1 : go.GoInt; var _2 : go.Error; } {
        var _exp = (0 : go.GoInt64), _base = (0 : go.GoInt), _err = (null : go.Error);
        var __tmp__ = _r.readByte(), _ch:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L226"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L227"
            if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                _err = (null : go.Error);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L230"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0i64 : go.GoInt64), _1 : (10 : go.GoInt), _2 : _err };
                _exp = __tmp__._0;
                _base = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L234"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _ch;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))))) {
                        _base = (10 : go.GoInt);
                        break;
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == ((112 : go.GoUInt8)) || __value__ == ((80 : go.GoUInt8))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L238"
                        if (_base2ok) {
                            _base = (2 : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L240"
                            break;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L242"
                        @:fallthrough {
                            __switchIndex__ = 2;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L244"
                        _r.unreadByte();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L245"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0i64 : go.GoInt64), _1 : (10 : go.GoInt), _2 : (null : go.Error) };
                            _exp = __tmp__._0;
                            _base = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                        break;
                    };
                };
                break;
            };
        };
        var _digits:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = _r.readByte();
            _ch = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L251"
        if (((_err == null) && (((_ch == (43 : go.GoUInt8)) || (_ch == (45 : go.GoUInt8)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L252"
            if (_ch == ((45 : go.GoUInt8))) {
                _digits = (_digits.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
            {
                var __tmp__ = _r.readByte();
                _ch = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        var _prev = (46 : go.GoInt32);
        var _invalSep = (false : Bool);
        var _hasDigits = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L266"
        while (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L267"
            if ((((48 : go.GoUInt8) <= _ch : Bool) && (_ch <= (57 : go.GoUInt8) : Bool) : Bool)) {
                _digits = (_digits.__append__(_ch) : go.Slice<go.GoUInt8>);
                _prev = (48 : go.GoInt32);
                _hasDigits = true;
            } else if (((_ch == (95 : go.GoUInt8)) && _sepOk : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L272"
                if (_prev != ((48 : go.GoInt32))) {
                    _invalSep = true;
                };
                _prev = (95 : go.GoInt32);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L277"
                _r.unreadByte();
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L278"
                break;
            };
            {
                var __tmp__ = _r.readByte();
                _ch = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L283"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            _err = (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L286"
        if (((_err == null) && !_hasDigits : Bool)) {
            _err = go._internal.math.big.Big__errnodigits._errNoDigits;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L289"
        if (_err == null) {
            {
                var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt((_digits : go.GoString)?.__copy__(), (10 : go.GoInt), (64 : go.GoInt));
                _exp = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L293"
        if (((_err == null) && ((_invalSep || (_prev == (95 : go.GoInt32)) : Bool)) : Bool)) {
            _err = go._internal.math.big.Big__errinvalsep._errInvalSep;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L297"
        return { _0 : _exp, _1 : _base, _2 : _err };
    }
