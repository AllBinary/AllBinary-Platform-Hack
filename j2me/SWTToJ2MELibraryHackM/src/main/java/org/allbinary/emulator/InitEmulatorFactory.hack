// Generated Code Do Not Modify
namespace org\allbinary\emulator;

class InitEmulatorFactory extends \java\lang\Object_ {
    public bool $initEmulator = false;
    public static bool $jci_InitEmulatorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InitEmulatorFactory) {
            return;
        }
        self::$jci_InitEmulatorFactory = true;
        self::$instance = (new \org\allbinary\emulator\InitEmulatorFactory())->jinit_InitEmulatorFactory_0();
    }

    public function initFields_InitEmulatorFactory(): this {
        $this->initEmulator = false;
        return $this;
    }

    public function jinit_InitEmulatorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitEmulatorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setInitEmulator_1(bool $initEmulator): void {
        $this->initEmulator = $initEmulator;
    }
    public function isInitEmulator_0(): bool {
        return $this->initEmulator;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitEmulatorFactory(): void {
    \org\allbinary\emulator\InitEmulatorFactory::jclinit();
}

