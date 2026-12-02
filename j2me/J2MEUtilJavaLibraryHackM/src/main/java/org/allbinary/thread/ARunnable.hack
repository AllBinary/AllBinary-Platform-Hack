// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ARunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public static bool $jci_ARunnable = false;

    public static function jclinit(): void {
        if (self::$jci_ARunnable) {
            return;
        }
        self::$jci_ARunnable = true;
    }

    public function initFields_ARunnable(): this {
        return $this;
    }

    public function jinit_ARunnable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ARunnable();
        return $this;
    }
    public function run_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ARunnable(): void {
    \org\allbinary\thread\ARunnable::jclinit();
}

