// Generated Code Do Not Modify
namespace org\allbinary\thread;

class NullABRunnable extends \org\allbinary\thread\ABRunnable {
    public static bool $jci_NullABRunnable = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NullABRunnable) {
            return;
        }
        self::$jci_NullABRunnable = true;
        self::$instance = (new \org\allbinary\thread\NullABRunnable())->jinit_NullABRunnable_0();
    }

    public function initFields_NullABRunnable(): this {
        return $this;
    }

    public function jinit_NullABRunnable_0(): this {
        $this->jinit_ABRunnable_0();
        $this->initFields_NullABRunnable();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function isRunning_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullABRunnable(): void {
    \org\allbinary\thread\NullABRunnable::jclinit();
}

