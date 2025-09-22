package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(_internal.golangdotorg.x.net.http2.hpack.Hpack.T_headerFieldTable_asInterface) class T_headerFieldTable_static_extension {
    @:keep
    @:tdfield
    static public function _idToIndex( _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>, _id:go.GoUInt64):go.GoUInt64 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L117"
        if ((_id <= (@:checkr _t ?? throw "null pointer dereference")._evictCount : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L118"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("id (%v) <= evictCount (%v)" : go.GoString), new go.AnyInterface(_id, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint64_kind))), new go.AnyInterface((@:checkr _t ?? throw "null pointer dereference")._evictCount, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint64_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _k = ((_id - (@:checkr _t ?? throw "null pointer dereference")._evictCount : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L121"
        if (_t != (_internal.golangdotorg.x.net.http2.hpack.Hpack__statictable._staticTable)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L122"
            return ((_t._len() : go.GoUInt64) - _k : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L124"
        return (_k + (1i64 : go.GoUInt64) : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function _search( _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>, _f:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):{ var _0 : go.GoUInt64; var _1 : Bool; } {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = _t;
        var _i = (0 : go.GoUInt64), _nameValueMatch = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L103"
        if (!_f.sensitive) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L104"
            {
                var _id = ((@:checkr _t ?? throw "null pointer dereference")._byNameValue[(new _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue(_f.name?.__copy__(), _f.value?.__copy__()) : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue)] ?? (0 : go.GoUInt64) : go.GoUInt64);
                if (_id != ((0i64 : go.GoUInt64))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L105"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : _t._idToIndex(_id), _1 : true };
                        _i = __tmp__._0;
                        _nameValueMatch = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L108"
        {
            var _id = ((@:checkr _t ?? throw "null pointer dereference")._byName[_f.name] ?? (0 : go.GoUInt64) : go.GoUInt64);
            if (_id != ((0i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L109"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : _t._idToIndex(_id), _1 : false };
                    _i = __tmp__._0;
                    _nameValueMatch = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L111"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : (0i64 : go.GoUInt64), _1 : false };
            _i = __tmp__._0;
            _nameValueMatch = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _evictOldest( _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>, _n:go.GoInt):Void {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L65"
        if ((_n > _t._len() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L66"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("evictOldest(%v) on table with %v entries" : go.GoString), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_t._len(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L68"
        {
            var _k = (0 : go.GoInt);
            while ((_k < _n : Bool)) {
                var _f = ((@:checkr _t ?? throw "null pointer dereference")._ents[(_k : go.GoInt)] : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField);
var _id = (((@:checkr _t ?? throw "null pointer dereference")._evictCount + (_k : go.GoUInt64) : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L71"
                if (((@:checkr _t ?? throw "null pointer dereference")._byName[_f.name] ?? (0 : go.GoUInt64)) == (_id)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L72"
                    if ((@:checkr _t ?? throw "null pointer dereference")._byName != null) (@:checkr _t ?? throw "null pointer dereference")._byName.__remove__(_f.name);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L74"
                {
                    var _p = ((new _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue(_f.name.__copy__(), _f.value.__copy__()) : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue) : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue);
                    if (((@:checkr _t ?? throw "null pointer dereference")._byNameValue[_p] ?? (0 : go.GoUInt64)) == (_id)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L75"
                        if ((@:checkr _t ?? throw "null pointer dereference")._byNameValue != null) (@:checkr _t ?? throw "null pointer dereference")._byNameValue.__remove__(_p);
                    };
                };
                _k++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L78"
        (@:checkr _t ?? throw "null pointer dereference")._ents.__copyTo__(((@:checkr _t ?? throw "null pointer dereference")._ents.__slice__(_n) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L79"
        {
            var _k = (_t._len() - _n : go.GoInt);
            while ((_k < _t._len() : Bool)) {
                (@:checkr _t ?? throw "null pointer dereference")._ents[(_k : go.GoInt)] = (new _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField() : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField);
                _k++;
            };
        };
        (@:checkr _t ?? throw "null pointer dereference")._ents = ((@:checkr _t ?? throw "null pointer dereference")._ents.__slice__(0, (_t._len() - _n : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L83"
        if ((((@:checkr _t ?? throw "null pointer dereference")._evictCount + (_n : go.GoUInt64) : go.GoUInt64) < (@:checkr _t ?? throw "null pointer dereference")._evictCount : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L84"
            throw new go.AnyInterface(("evictCount overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _t ?? throw "null pointer dereference")._evictCount = ((@:checkr _t ?? throw "null pointer dereference")._evictCount + ((_n : go.GoUInt64)) : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function _addEntry( _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>, _f:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):Void {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = _t;
        var _id = (((_t._len() : go.GoUInt64) + (@:checkr _t ?? throw "null pointer dereference")._evictCount : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64);
        (@:checkr _t ?? throw "null pointer dereference")._byName[_f.name] = _id;
        (@:checkr _t ?? throw "null pointer dereference")._byNameValue[(new _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue(_f.name?.__copy__(), _f.value?.__copy__()) : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue)] = _id;
        (@:checkr _t ?? throw "null pointer dereference")._ents = ((@:checkr _t ?? throw "null pointer dereference")._ents.__append__(_f?.__copy__()) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
    }
    @:keep
    @:tdfield
    static public function _len( _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>):go.GoInt {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/tables.go#L52"
        return ((@:checkr _t ?? throw "null pointer dereference")._ents.length);
    }
    @:keep
    @:tdfield
    static public function _init( _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>):Void {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = _t;
        (@:checkr _t ?? throw "null pointer dereference")._byName = (({
            final x = new go.GoMap.GoStringMap<go.GoUInt64>();
            x.__defaultValue__ = () -> (0 : go.GoUInt64);
            {};
            x;
        } : go.GoMap<go.GoString, go.GoUInt64>) : go.GoMap<go.GoString, go.GoUInt64>);
        (@:checkr _t ?? throw "null pointer dereference")._byNameValue = (({
            final x = new go.GoMap.GoObjectMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>();
            x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_t_pairnamevaluedott_pairnamevalue.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_t_pairnamevaluedotT_pairNameValue);
            x.__defaultValue__ = () -> (0 : go.GoUInt64);
            {};
            cast x;
        } : go.GoMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>) : go.GoMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>);
    }
}
