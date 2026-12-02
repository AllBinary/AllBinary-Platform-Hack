// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABStack extends \java\util\Stack {
    public static bool $jci_ABStack = false;

    public static function jclinit(): void {
        if (self::$jci_ABStack) {
            return;
        }
        self::$jci_ABStack = true;
    }

    public function initFields_ABStack(): this {
        return $this;
    }

    public function jinit_ABStack_0(): this {
        $this->jinit_Stack_0();
        $this->initFields_ABStack();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABStack(): void {
    \org\allbinary\util\ABStack::jclinit();
}

