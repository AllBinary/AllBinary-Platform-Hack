// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class AbFileLocalInputStream extends \org\allbinary\logic\io\AbFileInputStream {
    public static bool $jci_AbFileLocalInputStream = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileLocalInputStream) {
            return;
        }
        self::$jci_AbFileLocalInputStream = true;
    }

    public function initFields_AbFileLocalInputStream(): this {
        return $this;
    }
    public function jinit_AbFileLocalInputStream_1(dynamic $file): this {
        $this->jinit_AbFileInputStream_1(\org\allbinary\logic\io\file\AbFileNativeUtil::get_1($file)->getPath_0());
        $this->initFields_AbFileLocalInputStream();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileLocalInputStream(): void {
    \org\allbinary\logic\io\AbFileLocalInputStream::jclinit();
}

