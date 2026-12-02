// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os\solaris;

class SolarisOS extends \org\allbinary\logic\system\os\GenericOperatingSystem {
    public static bool $jci_SolarisOS = false;

    public static function jclinit(): void {
        if (self::$jci_SolarisOS) {
            return;
        }
        self::$jci_SolarisOS = true;
    }

    public function initFields_SolarisOS(): this {
        return $this;
    }
    public function jinit_SolarisOS_0(): this {
        $this->jinit_GenericOperatingSystem_0();
        $this->initFields_SolarisOS();
        $this->scalable = true;
        return $this;
    }
    public function isAutoHide_0(): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_SolarisOS(): void {
    \org\allbinary\logic\system\os\solaris\SolarisOS::jclinit();
}

