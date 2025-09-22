package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _newDeflateFast():go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L64"
        return (go.Go.setRef(({ _cur : (65535 : go.GoInt32), _prev : (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (65535 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>) } : go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_deflatefastdott_deflatefast.__type__godot_internaldotcompressdotflatedotFlate_t_deflatefastdotT_deflateFast })) : go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>);
    }
