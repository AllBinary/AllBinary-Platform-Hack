// Generated Code Do Not Modify
namespace org\allbinary\debug;

class AndroidDebug extends \java\lang\Object_ implements \org\allbinary\debug\DebugInterface {
    public int $startTime = 0;
    public bool $running = false;
    public int $bufferSize = 0;
    public static bool $jci_AndroidDebug = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidDebug) {
            return;
        }
        self::$jci_AndroidDebug = true;
    }

    public function initFields_AndroidDebug(): this {
        $this->startTime = \java\lang\Long::$MAX_VALUE;
        $this->running = false;
        $this->bufferSize = \JR::i32(\JR::i32(32 * 1024) * 1024);
        return $this;
    }

    public function jinit_AndroidDebug_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AndroidDebug();
        return $this;
    }
    public function start_0(): void {
        $this->setStartTime_1(\java\lang\System::currentTimeMillis_0());
        \android\os\Debug::startMethodTracing_2('trace', $this->bufferSize);
        $this->setRunning_1(true);
    }
    public function stop_0(): void {
        $this->startTime = \java\lang\Long::$MAX_VALUE;
        \android\os\Debug::stopMethodTracing_0();
        $this->setRunning_1(false);
    }
    public function getMaxTime_0(): int {
        return 120000;
    }
    public function setStartTime_1(int $startTime): void {
        $this->startTime = $startTime;
    }
    public function getStartTime_0(): int {
        return $this->startTime;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
    }
    public function isRunning_0(): bool {
        return $this->running;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidDebug(): void {
    \org\allbinary\debug\AndroidDebug::jclinit();
}

