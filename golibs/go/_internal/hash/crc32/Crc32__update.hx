package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _update(_crc:go.GoUInt32, _tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>, _p:go.Slice<go.GoUInt8>, _checkInitIEEE:Bool):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L210"
        if ((go._internal.hash.crc32.Crc32__havecastagnoli._haveCastagnoli.load() && (_tab == go._internal.hash.crc32.Crc32__castagnolitable._castagnoliTable) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L212"
            return go._internal.hash.crc32.Crc32__updatecastagnoli._updateCastagnoli(_crc, _p);
        } else if (_tab == (go._internal.hash.crc32.Crc32_ieeetable.iEEETable)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L214"
            if (_checkInitIEEE) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L215"
                go._internal.hash.crc32.Crc32__ieeeonce._ieeeOnce.do_(go._internal.hash.crc32.Crc32__ieeeinit._ieeeInit);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L217"
            return go._internal.hash.crc32.Crc32__updateieee._updateIEEE(_crc, _p);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L219"
            return go._internal.hash.crc32.Crc32__simpleupdate._simpleUpdate(_crc, _tab, _p);
        };
    }
