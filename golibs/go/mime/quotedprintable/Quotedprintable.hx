package go.mime.quotedprintable;
/**
    * Reader is a quoted-printable decoder.
    
    
    * @see https://pkg.go.dev/mime/quotedprintable/#Reader
**/
@:eager typedef Reader = go._internal.mime.quotedprintable.Quotedprintable_reader.Reader;
/**
    * A Writer is a quoted-printable writer that implements io.WriteCloser.
    
    
    * @see https://pkg.go.dev/mime/quotedprintable/#Writer
**/
@:eager typedef Writer = go._internal.mime.quotedprintable.Quotedprintable_writer.Writer;
@:eager typedef Reader_asInterface = go._internal.mime.quotedprintable.Quotedprintable_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = go._internal.mime.quotedprintable.Quotedprintable_readerpointer.ReaderPointer;
@:eager typedef Writer_asInterface = go._internal.mime.quotedprintable.Quotedprintable_writer_asinterface.Writer_asInterface;
@:eager typedef WriterPointer = go._internal.mime.quotedprintable.Quotedprintable_writerpointer.WriterPointer;
@:eager typedef ReaderPointer_asInterface = go._internal.mime.quotedprintable.Quotedprintable_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = go._internal.mime.quotedprintable.Quotedprintable_readerpointerpointer.ReaderPointerPointer;
@:eager typedef WriterPointer_asInterface = go._internal.mime.quotedprintable.Quotedprintable_writerpointer_asinterface.WriterPointer_asInterface;
@:eager typedef WriterPointerPointer = go._internal.mime.quotedprintable.Quotedprintable_writerpointerpointer.WriterPointerPointer;
/**
    * Package quotedprintable implements quoted-printable encoding as specified by
    * RFC 2045.
**/
class Quotedprintable {
    /**
        * NewReader returns a quoted-printable reader, decoding from r.
        * @see https://pkg.go.dev/mime/quotedprintable/#NewReader
    **/
    static public inline function newReader(_r:go._internal.io.Io_reader.Reader):go.Ref<go._internal.mime.quotedprintable.Quotedprintable_reader.Reader> return go._internal.mime.quotedprintable.Quotedprintable_newreader.newReader(_r);
    /**
        * NewWriter returns a new Writer that writes to w.
        * @see https://pkg.go.dev/mime/quotedprintable/#NewWriter
    **/
    static public inline function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> return go._internal.mime.quotedprintable.Quotedprintable_newwriter.newWriter(_w);
}
