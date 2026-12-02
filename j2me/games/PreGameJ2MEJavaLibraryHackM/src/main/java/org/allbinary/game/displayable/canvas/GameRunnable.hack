// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public int $WAIT = 0;
    public int $FAST = 0;
    public int $waitInMillis = 0;
    public static bool $jci_GameRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_GameRunnable) {
            return;
        }
        self::$jci_GameRunnable = true;
    }

    public function initFields_GameRunnable(): this {
        $this->WAIT = 240;
        $this->FAST = 60;
        $this->waitInMillis = $this->WAIT;
        return $this;
    }
    public function jinit_GameRunnable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameRunnable();
        return $this;
    }
    public function run_0(): void {
        \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->process_0();
    }
    public function processLoopSleep_0(): void {
        \java\lang\Thread::sleep_1($this->waitInMillis);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameRunnable(): void {
    \org\allbinary\game\displayable\canvas\GameRunnable::jclinit();
}

