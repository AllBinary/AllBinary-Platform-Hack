// Generated Code Do Not Modify
namespace org\allbinary\thread;

class NullPriorityRunnable extends \java\lang\Object_ implements \org\allbinary\thread\PriorityRunnable {
    public static bool $jci_NullPriorityRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_NullPriorityRunnable) {
            return;
        }
        self::$jci_NullPriorityRunnable = true;
    }

    public function initFields_NullPriorityRunnable(): this {
        return $this;
    }

    public function jinit_NullPriorityRunnable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullPriorityRunnable();
        return $this;
    }
    public function getPriority_0(): int {
        return 0;
    }
    public function isDone_0(): bool {
        return true;
    }
    public function reset_0(): void {
    }
    public function run_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullPriorityRunnable(): void {
    \org\allbinary\thread\NullPriorityRunnable::jclinit();
}

