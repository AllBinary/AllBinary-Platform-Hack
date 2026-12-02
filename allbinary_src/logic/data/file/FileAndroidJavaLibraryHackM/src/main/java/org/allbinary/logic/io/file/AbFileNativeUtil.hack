// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class AbFileNativeUtil extends \java\lang\Object_ {
    public static bool $jci_AbFileNativeUtil = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileNativeUtil) {
            return;
        }
        self::$jci_AbFileNativeUtil = true;
    }

    public function initFields_AbFileNativeUtil(): this {
        return $this;
    }

    public function jinit_AbFileNativeUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbFileNativeUtil();
        return $this;
    }
    public static function get_1(dynamic $file): dynamic {
        return $file->getFile_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileNativeUtil(): void {
    \org\allbinary\logic\io\file\AbFileNativeUtil::jclinit();
}

