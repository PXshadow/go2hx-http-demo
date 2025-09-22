package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function newName(_n:go.GoString, _tag:go.GoString, _exported:Bool, _embedded:Bool):go._internal.internal.abi.Abi_name.Name {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L677"
        if (((_n.length) >= (536870912 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L678"
            throw new go.AnyInterface(((("abi.NewName: name too long: " : go.GoString) + (_n.__slice__(0, (1024 : go.GoInt)) : go.GoString)?.__copy__() : go.GoString) + ("..." : go.GoString)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L680"
        if (((_tag.length) >= (536870912 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L681"
            throw new go.AnyInterface(((("abi.NewName: tag too long: " : go.GoString) + (_tag.__slice__(0, (1024 : go.GoInt)) : go.GoString)?.__copy__() : go.GoString) + ("..." : go.GoString)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _nameLen:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(10, 10).__setNumber32__();
        var _tagLen:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(10, 10).__setNumber32__();
        var _nameLenLen = (go._internal.internal.abi.Abi__writevarint._writeVarint((_nameLen.__slice__(0) : go.Slice<go.GoUInt8>), (_n.length)) : go.GoInt);
        var _tagLenLen = (go._internal.internal.abi.Abi__writevarint._writeVarint((_tagLen.__slice__(0) : go.Slice<go.GoUInt8>), (_tag.length)) : go.GoInt);
        var _bits:go.GoUInt8 = (0 : go.GoUInt8);
        var _l = (((1 : go.GoInt) + _nameLenLen : go.GoInt) + (_n.length) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L690"
        if (_exported) {
            _bits = (_bits | ((1 : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L693"
        if (((_tag.length) > (0 : go.GoInt) : Bool)) {
            _l = (_l + ((_tagLenLen + (_tag.length) : go.GoInt)) : go.GoInt);
            _bits = (_bits | ((2 : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L697"
        if (_embedded) {
            _bits = (_bits | ((8 : go.GoUInt8)) : go.GoUInt8);
        };
        var _b = (new go.Slice<go.GoUInt8>((_l : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b[(0 : go.GoInt)] = _bits;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L703"
        (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((_nameLen.__slice__(0, _nameLenLen) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L704"
        (_b.__slice__(((1 : go.GoInt) + _nameLenLen : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L705"
        if (((_tag.length) > (0 : go.GoInt) : Bool)) {
            var _tb = (_b.__slice__((((1 : go.GoInt) + _nameLenLen : go.GoInt) + (_n.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L707"
            _tb.__copyTo__((_tagLen.__slice__(0, _tagLenLen) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L708"
            (_tb.__slice__(_tagLenLen) : go.Slice<go.GoUInt8>).__copyTo__(_tag);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L711"
        return ({ bytes : go.Go.pointer(_b[(0 : go.GoInt)]) } : go._internal.internal.abi.Abi_name.Name);
    }
