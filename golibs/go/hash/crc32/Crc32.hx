package go.hash.crc32;
/**
    * The size of a CRC-32 checksum in bytes.
    
    
**/
var size : go.GoUInt64 = 4i64;
/**
    * IEEE is by far and away the most common CRC-32 polynomial.
    * Used by ethernet (IEEE 802.3), v.42, fddi, gzip, zip, png, ...
    
    
**/
var iEEE : go.GoUInt64 = 3988292384i64;
/**
    * Castagnoli's polynomial, used in iSCSI.
    * Has better error detection characteristics than IEEE.
    * https://dx.doi.org/10.1109/26.231911
    
    
**/
var castagnoli : go.GoUInt64 = 2197175160i64;
/**
    * Koopman's polynomial.
    * Also has better error detection characteristics than IEEE.
    * https://dx.doi.org/10.1109/DSN.2002.1028931
    
    
**/
var koopman : go.GoUInt64 = 3945912366i64;
/**
    * IEEETable is the table for the IEEE polynomial.
    
    
**/
var iEEETable(get, set) : go.Ref<go._internal.hash.crc32.Crc32_table.Table>;
private function get_iEEETable():go.Ref<go._internal.hash.crc32.Crc32_table.Table> return go._internal.hash.crc32.Crc32_ieeetable.iEEETable;
private function set_iEEETable(v:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):go.Ref<go._internal.hash.crc32.Crc32_table.Table> {
    go._internal.hash.crc32.Crc32_ieeetable.iEEETable = v;
    return v;
}
/**
    * Table is a 256-word table representing the polynomial for efficient processing.
    * @see https://pkg.go.dev/hash/crc32/#Table
**/
@:eager typedef Table = go._internal.hash.crc32.Crc32_table.Table;
@:eager typedef Table_asInterface = go._internal.hash.crc32.Crc32_table_asinterface.Table_asInterface;
@:eager typedef TablePointer = go._internal.hash.crc32.Crc32_tablepointer.TablePointer;
@:eager typedef TablePointer_asInterface = go._internal.hash.crc32.Crc32_tablepointer_asinterface.TablePointer_asInterface;
@:eager typedef TablePointerPointer = go._internal.hash.crc32.Crc32_tablepointerpointer.TablePointerPointer;
/**
    * Package crc32 implements the 32-bit cyclic redundancy check, or CRC-32,
    * checksum. See https://en.wikipedia.org/wiki/Cyclic_redundancy_check for
    * information.
    * 
    * Polynomials are represented in LSB-first form also known as reversed representation.
    * 
    * See https://en.wikipedia.org/wiki/Mathematics_of_cyclic_redundancy_checks#Reversed_representations_and_reciprocal_polynomials
    * for information.
**/
class Crc32 {
    /**
        * MakeTable returns a Table constructed from the specified polynomial.
        * The contents of this Table must not be modified.
        * @see https://pkg.go.dev/hash/crc32/#MakeTable
    **/
    static public inline function makeTable(_poly:go.GoUInt32):go.Ref<go._internal.hash.crc32.Crc32_table.Table> return go._internal.hash.crc32.Crc32_maketable.makeTable(_poly);
    /**
        * New creates a new hash.Hash32 computing the CRC-32 checksum using the
        * polynomial represented by the Table. Its Sum method will lay the
        * value out in big-endian byte order. The returned Hash32 also
        * implements encoding.BinaryMarshaler and encoding.BinaryUnmarshaler to
        * marshal and unmarshal the internal state of the hash.
        * @see https://pkg.go.dev/hash/crc32/#New_
    **/
    static public inline function new_(_tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):go._internal.hash.Hash_hash32.Hash32 return go._internal.hash.crc32.Crc32_new_.new_(_tab);
    /**
        * NewIEEE creates a new hash.Hash32 computing the CRC-32 checksum using
        * the IEEE polynomial. Its Sum method will lay the value out in
        * big-endian byte order. The returned Hash32 also implements
        * encoding.BinaryMarshaler and encoding.BinaryUnmarshaler to marshal
        * and unmarshal the internal state of the hash.
        * @see https://pkg.go.dev/hash/crc32/#NewIEEE
    **/
    static public inline function newIEEE():go._internal.hash.Hash_hash32.Hash32 return go._internal.hash.crc32.Crc32_newieee.newIEEE();
    /**
        * Update returns the result of adding the bytes in p to the crc.
        * @see https://pkg.go.dev/hash/crc32/#Update
    **/
    static public inline function update(_crc:go.GoUInt32, _tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>, _p:go.Slice<go.GoUInt8>):go.GoUInt32 return go._internal.hash.crc32.Crc32_update.update(_crc, _tab, _p);
    /**
        * Checksum returns the CRC-32 checksum of data
        * using the polynomial represented by the Table.
        * @see https://pkg.go.dev/hash/crc32/#Checksum
    **/
    static public inline function checksum(_data:go.Slice<go.GoUInt8>, _tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):go.GoUInt32 return go._internal.hash.crc32.Crc32_checksum.checksum(_data, _tab);
    /**
        * ChecksumIEEE returns the CRC-32 checksum of data
        * using the IEEE polynomial.
        * @see https://pkg.go.dev/hash/crc32/#ChecksumIEEE
    **/
    static public inline function checksumIEEE(_data:go.Slice<go.GoUInt8>):go.GoUInt32 return go._internal.hash.crc32.Crc32_checksumieee.checksumIEEE(_data);
}
