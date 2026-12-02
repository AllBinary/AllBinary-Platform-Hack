// Generated Code Do Not Modify
namespace org\allbinary\logic\control\crypt\file;

class CryptFileWriter extends \java\lang\Object_ {
    public static bool $jci_CryptFileWriter = false;

    public static function jclinit(): void {
        if (self::$jci_CryptFileWriter) {
            return;
        }
        self::$jci_CryptFileWriter = true;
    }

    public function initFields_CryptFileWriter(): this {
        return $this;
    }
    public function jinit_CryptFileWriter_2(dynamic $decryptedExtension, dynamic $encryptedExtension): this {
        $this->jinit_Object_0();
        $this->initFields_CryptFileWriter();
        return $this;
    }
    public function write_2(dynamic $fileAbPath, dynamic $document): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CryptFileWriter(): void {
    \org\allbinary\logic\control\crypt\file\CryptFileWriter::jclinit();
}

