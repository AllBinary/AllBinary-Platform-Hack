// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class NoOperatingSystem extends \org\allbinary\logic\system\os\GenericOperatingSystem {
    public static bool $jci_NoOperatingSystem = false;
    public static dynamic $NO_OPERATING_SYSTEM = null;

    public static function jclinit(): void {
        if (self::$jci_NoOperatingSystem) {
            return;
        }
        self::$jci_NoOperatingSystem = true;
        self::$NO_OPERATING_SYSTEM = (new \org\allbinary\logic\system\os\GenericOperatingSystem())->jinit_GenericOperatingSystem_0();
    }

    public function initFields_NoOperatingSystem(): this {
        return $this;
    }
    public function jinit_NoOperatingSystem_0(): this {
        $this->jinit_GenericOperatingSystem_0();
        $this->initFields_NoOperatingSystem();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoOperatingSystem(): void {
    \org\allbinary\logic\system\os\NoOperatingSystem::jclinit();
}

