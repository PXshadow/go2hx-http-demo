package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
function _getUniversalType(_t:go._internal.reflect.Reflect_type_.Type_):{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } {
        var _matchAny = false, _tagNumber = (0 : go.GoInt), _isCompound = false, _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L152"
        {
            final __value__ = _t;
            if ((__value__.string() : String) == (go._internal.encoding.asn1.Asn1__rawvaluetype._rawValueType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L154"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : true, _1 : (-1 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if ((__value__.string() : String) == (go._internal.encoding.asn1.Asn1__objectidentifiertype._objectIdentifierType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L156"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (6 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if ((__value__.string() : String) == (go._internal.encoding.asn1.Asn1__bitstringtype._bitStringType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L158"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (3 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if ((__value__.string() : String) == (go._internal.encoding.asn1.Asn1__timetype._timeType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L160"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (23 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if ((__value__.string() : String) == (go._internal.encoding.asn1.Asn1__enumeratedtype._enumeratedType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L162"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (10 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if ((__value__.string() : String) == (go._internal.encoding.asn1.Asn1__biginttype._bigIntType.string() : String)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L164"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (2 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L166"
        {
            final __value__ = _t.kind();
            if (__value__ == ((1u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L168"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (1 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L170"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (2 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if (__value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L172"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (16 : go.GoInt), _2 : true, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if (__value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L174"
                if (_t.elem().kind() == ((8u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L175"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (4 : go.GoInt), _2 : false, _3 : true };
                        _matchAny = __tmp__._0;
                        _tagNumber = __tmp__._1;
                        _isCompound = __tmp__._2;
                        _ok = __tmp__._3;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L177"
                if (go._internal.strings.Strings_hassuffix.hasSuffix(_t.name()?.__copy__(), ("SET" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L178"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (17 : go.GoInt), _2 : true, _3 : true };
                        _matchAny = __tmp__._0;
                        _tagNumber = __tmp__._1;
                        _isCompound = __tmp__._2;
                        _ok = __tmp__._3;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L180"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (16 : go.GoInt), _2 : true, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            } else if (__value__ == ((24u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L182"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (19 : go.GoInt), _2 : false, _3 : true };
                    _matchAny = __tmp__._0;
                    _tagNumber = __tmp__._1;
                    _isCompound = __tmp__._2;
                    _ok = __tmp__._3;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L184"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoInt; var _2 : Bool; var _3 : Bool; } = { _0 : false, _1 : (0 : go.GoInt), _2 : false, _3 : false };
            _matchAny = __tmp__._0;
            _tagNumber = __tmp__._1;
            _isCompound = __tmp__._2;
            _ok = __tmp__._3;
            __tmp__;
        };
    }
