// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class AbDataInputStream extends \java\io\DataInputStream {
    public static bool $jci_AbDataInputStream = false;

    public static function jclinit(): void {
        if (self::$jci_AbDataInputStream) {
            return;
        }
        self::$jci_AbDataInputStream = true;
    }

    public function initFields_AbDataInputStream(): this {
        return $this;
    }
    public function jinit_AbDataInputStream_1(dynamic $out): this {
        $this->jinit_DataInputStream_1($out);
        $this->initFields_AbDataInputStream();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbDataInputStream(): void {
    \org\allbinary\logic\io\AbDataInputStream::jclinit();
}

