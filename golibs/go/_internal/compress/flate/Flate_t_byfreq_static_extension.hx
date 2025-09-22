package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_byFreq_asInterface) class T_byFreq_static_extension {
    @:keep
    @:tdfield
    static public function swap( _s:go._internal.compress.flate.Flate_t_byfreq.T_byFreq, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _s:go._internal.compress.flate.Flate_t_byfreq.T_byFreq = _s;
        {
            final __tmp__0 = _s[(_j : go.GoInt)];
            final __tmp__1 = _s[(_i : go.GoInt)];
            final __tmp__2 = _s;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = _s;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function less( _s:go._internal.compress.flate.Flate_t_byfreq.T_byFreq, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _s:go._internal.compress.flate.Flate_t_byfreq.T_byFreq = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L335"
        if (_s[(_i : go.GoInt)]._freq == (_s[(_j : go.GoInt)]._freq)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L336"
            return (_s[(_i : go.GoInt)]._literal < _s[(_j : go.GoInt)]._literal : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L338"
        return (_s[(_i : go.GoInt)]._freq < _s[(_j : go.GoInt)]._freq : Bool);
    }
    @:keep
    @:tdfield
    static public function len( _s:go._internal.compress.flate.Flate_t_byfreq.T_byFreq):go.GoInt {
        @:recv var _s:go._internal.compress.flate.Flate_t_byfreq.T_byFreq = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L332"
        return (_s.length);
    }
    @:keep
    @:tdfield
    static public function _sort( _s:go.Ref<go._internal.compress.flate.Flate_t_byfreq.T_byFreq>, _a:go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>):Void {
        @:recv var _s:go.Ref<go._internal.compress.flate.Flate_t_byfreq.T_byFreq> = _s;
        @:_1 (_s : go._internal.compress.flate.Flate_t_byfreq.T_byFreq).__setData__((_a : go._internal.compress.flate.Flate_t_byfreq.T_byFreq));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L329"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_byfreqdott_byfreq.__type__godot_internaldotcompressdotflatedotFlate_t_byfreqdotT_byFreq })));
    }
}
