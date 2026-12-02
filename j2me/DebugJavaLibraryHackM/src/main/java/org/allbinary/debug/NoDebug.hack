// Generated Code Do Not Modify
namespace org\allbinary\debug;

class NoDebug extends \java\lang\Object_ implements \org\allbinary\debug\DebugInterface {
    public static bool $jci_NoDebug = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NoDebug) {
            return;
        }
        self::$jci_NoDebug = true;
        self::$SINGLETON = (new \org\allbinary\debug\NoDebug())->jinit_NoDebug_0();
    }

    public function initFields_NoDebug(): this {
        return $this;
    }

    public function jinit_NoDebug_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoDebug();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function start_0(): void {
    }
    public function stop_0(): void {
    }
    public function getMaxTime_0(): int {
        return 10000;
    }
    public function getStartTime_0(): int {
        return 0;
    }
    public function isRunning_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoDebug(): void {
    \org\allbinary\debug\NoDebug::jclinit();
}

