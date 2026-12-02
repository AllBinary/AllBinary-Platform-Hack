// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money;

class MoneyException extends \java\lang\Exception {
    public static bool $jci_MoneyException = false;

    public static function jclinit(): void {
        if (self::$jci_MoneyException) {
            return;
        }
        self::$jci_MoneyException = true;
    }

    public function initFields_MoneyException(): this {
        return $this;
    }
    public function jinit_MoneyException_0(): this {
        $this->jinit_Exception_0();
        $this->initFields_MoneyException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MoneyException(): void {
    \org\allbinary\business\user\commerce\money\MoneyException::jclinit();
}

