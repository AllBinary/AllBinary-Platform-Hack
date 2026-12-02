// Generated Code Do Not Modify
namespace org\allbinary\thread;

class NullRunnable extends \org\allbinary\thread\ARunnable {
    public static bool $jci_NullRunnable = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NullRunnable) {
            return;
        }
        self::$jci_NullRunnable = true;
        self::$instance = (new \org\allbinary\thread\NullRunnable())->jinit_NullRunnable_0();
    }

    public function initFields_NullRunnable(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_NullRunnable_0(): this {
        $this->jinit_ARunnable_0();
        $this->initFields_NullRunnable();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRunnable(): void {
    \org\allbinary\thread\NullRunnable::jclinit();
}

