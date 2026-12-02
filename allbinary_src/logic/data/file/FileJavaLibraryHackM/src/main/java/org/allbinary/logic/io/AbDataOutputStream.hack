// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class AbDataOutputStream extends \java\io\DataOutputStream {
    public static bool $jci_AbDataOutputStream = false;

    public static function jclinit(): void {
        if (self::$jci_AbDataOutputStream) {
            return;
        }
        self::$jci_AbDataOutputStream = true;
    }

    public function initFields_AbDataOutputStream(): this {
        return $this;
    }
    public function jinit_AbDataOutputStream_1(dynamic $out): this {
        $this->jinit_DataOutputStream_1($out);
        $this->initFields_AbDataOutputStream();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbDataOutputStream(): void {
    \org\allbinary\logic\io\AbDataOutputStream::jclinit();
}

