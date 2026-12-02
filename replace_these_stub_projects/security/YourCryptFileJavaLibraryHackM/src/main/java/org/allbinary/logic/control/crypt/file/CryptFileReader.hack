// Generated Code Do Not Modify
namespace org\allbinary\logic\control\crypt\file;

class CryptFileReader extends \java\lang\Object_ {
    public static bool $jci_CryptFileReader = false;

    public static function jclinit(): void {
        if (self::$jci_CryptFileReader) {
            return;
        }
        self::$jci_CryptFileReader = true;
    }

    public function initFields_CryptFileReader(): this {
        return $this;
    }
    public function jinit_CryptFileReader_2(dynamic $decryptedExtension, dynamic $encryptedExtension): this {
        $this->jinit_Object_0();
        $this->initFields_CryptFileReader();
        return $this;
    }
    public function get_1(dynamic $fileAbPath): dynamic {
        return null;
    }
    public function getInputStream_1(dynamic $fileAbPath): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_CryptFileReader(): void {
    \org\allbinary\logic\control\crypt\file\CryptFileReader::jclinit();
}

