package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _choosePivot_func(_data:go._internal.sort.Sort_t_lessswap.T_lessSwap, _a:go.GoInt, _b:go.GoInt):{ var _0 : go.GoInt; var _1 : go._internal.sort.Sort_t_sortedhint.T_sortedHint; } {
        var _pivot = (0 : go.GoInt), _hint = ((0 : go.GoInt) : go._internal.sort.Sort_t_sortedhint.T_sortedHint);
        {};
        var _l = (_b - _a : go.GoInt);
        var _swaps:go.GoInt = (0 : go.GoInt), _swaps__pointer__ = go.Go.pointer(_swaps), _i = (_a + ((_l / (4 : go.GoInt) : go.GoInt) * (1 : go.GoInt) : go.GoInt) : go.GoInt), _j = (_a + ((_l / (4 : go.GoInt) : go.GoInt) * (2 : go.GoInt) : go.GoInt) : go.GoInt), _k = (_a + ((_l / (4 : go.GoInt) : go.GoInt) * (3 : go.GoInt) : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L276"
        if ((_l >= (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L277"
            if ((_l >= (50 : go.GoInt) : Bool)) {
                _i = go._internal.sort.Sort__medianadjacent_func._medianAdjacent_func(_data?.__copy__(), _i, _swaps__pointer__);
                _j = go._internal.sort.Sort__medianadjacent_func._medianAdjacent_func(_data?.__copy__(), _j, _swaps__pointer__);
                _k = go._internal.sort.Sort__medianadjacent_func._medianAdjacent_func(_data?.__copy__(), _k, _swaps__pointer__);
            };
            _j = go._internal.sort.Sort__median_func._median_func(_data?.__copy__(), _i, _j, _k, _swaps__pointer__);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L287"
        {
            final __value__ = _swaps;
            if (__value__ == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L289"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.sort.Sort_t_sortedhint.T_sortedHint; } = { _0 : _j, _1 : (1 : go._internal.sort.Sort_t_sortedhint.T_sortedHint) };
                    _pivot = __tmp__._0;
                    _hint = __tmp__._1;
                    __tmp__;
                };
            } else if (__value__ == ((12 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L291"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.sort.Sort_t_sortedhint.T_sortedHint; } = { _0 : _j, _1 : (2 : go._internal.sort.Sort_t_sortedhint.T_sortedHint) };
                    _pivot = __tmp__._0;
                    _hint = __tmp__._1;
                    __tmp__;
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/sort/zsortfunc.go#L293"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.sort.Sort_t_sortedhint.T_sortedHint; } = { _0 : _j, _1 : (0 : go._internal.sort.Sort_t_sortedhint.T_sortedHint) };
                    _pivot = __tmp__._0;
                    _hint = __tmp__._1;
                    __tmp__;
                };
            };
        };
    }
