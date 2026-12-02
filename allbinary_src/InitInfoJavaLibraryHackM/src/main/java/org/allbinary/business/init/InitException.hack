// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class InitException extends \java\lang\Exception {
    public static bool $jci_InitException = false;

    public static function jclinit(): void {
        if (self::$jci_InitException) {
            return;
        }
        self::$jci_InitException = true;
    }

    public function initFields_InitException(): this {
        return $this;
    }
    public function jinit_InitException_0(): this {
        $this->jinit_Exception_0();
        $this->initFields_InitException();
        return $this;
    }
    public function jinit_InitException_1(dynamic $msg): this {
        $this->jinit_Exception_1($msg);
        $this->initFields_InitException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitException(): void {
    \org\allbinary\business\init\InitException::jclinit();
}

