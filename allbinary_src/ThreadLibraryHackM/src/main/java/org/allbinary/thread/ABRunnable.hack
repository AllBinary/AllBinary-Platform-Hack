// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ABRunnable extends \java\lang\Object_ implements \org\allbinary\thread\RunnableInterface {
    public bool $running = false;
    public static bool $jci_ABRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_ABRunnable) {
            return;
        }
        self::$jci_ABRunnable = true;
    }

    public function initFields_ABRunnable(): this {
        $this->running = false;
        return $this;
    }

    public function jinit_ABRunnable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ABRunnable();
        return $this;
    }
    public function setThread_1(dynamic $thread): void {
    }
    public function isRunning_0(): bool {
        return $this->running;
    }
    public function setRunning_1(bool $running): void {
        $this->running = $running;
    }
    public function run_0(): void {
    }
    public function getType_0(): int {
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABRunnable(): void {
    \org\allbinary\thread\ABRunnable::jclinit();
}

