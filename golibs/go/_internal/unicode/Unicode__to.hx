package go._internal.unicode;
function _to(__case:go.GoInt, _r:go.GoInt32, _caseRange:go.Slice<go._internal.unicode.Unicode_caserange.CaseRange>):{ var _0 : go.GoInt32; var _1 : Bool; } {
        var _mappedRune = (0 : go.GoInt32), _foundMapping = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L212"
        if (((__case < (0 : go.GoInt) : Bool) || ((3 : go.GoInt) <= __case : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L213"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : (65533 : go.GoInt32), _1 : false };
                _mappedRune = __tmp__._0;
                _foundMapping = __tmp__._1;
                __tmp__;
            };
        };
        var _lo = (0 : go.GoInt);
        var _hi = (_caseRange.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L218"
        while ((_lo < _hi : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoInt)) / (2 : go.GoInt) : go.GoInt) : go.GoInt);
            var _cr = (_caseRange[(_m : go.GoInt)] : go._internal.unicode.Unicode_caserange.CaseRange);
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L221"
            if ((((_cr.lo : go.GoInt32) <= _r : Bool) && (_r <= (_cr.hi : go.GoInt32) : Bool) : Bool)) {
                var _delta = (_cr.delta[(__case : go.GoInt)] : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L223"
                if ((_delta > (1114111 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L234"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : ((_cr.lo : go.GoInt32) + (((((_r - (_cr.lo : go.GoInt32) : go.GoInt32)) & (((1 : go.GoInt32) ^ (-1i64 : go.GoInt32) : go.GoInt32)) : go.GoInt32) | ((__case & (1 : go.GoInt) : go.GoInt) : go.GoInt32) : go.GoInt32)) : go.GoInt32), _1 : true };
                        _mappedRune = __tmp__._0;
                        _foundMapping = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L236"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : (_r + _delta : go.GoInt32), _1 : true };
                    _mappedRune = __tmp__._0;
                    _foundMapping = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L238"
            if ((_r < (_cr.lo : go.GoInt32) : Bool)) {
                _hi = _m;
            } else {
                _lo = (_m + (1 : go.GoInt) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L244"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; } = { _0 : _r, _1 : false };
            _mappedRune = __tmp__._0;
            _foundMapping = __tmp__._1;
            __tmp__;
        };
    }
