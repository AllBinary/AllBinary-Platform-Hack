// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os\linux;

class LinuxOS extends \org\allbinary\logic\system\os\GenericOperatingSystem {
    public static bool $jci_LinuxOS = false;

    public static function jclinit(): void {
        if (self::$jci_LinuxOS) {
            return;
        }
        self::$jci_LinuxOS = true;
    }

    public function initFields_LinuxOS(): this {
        return $this;
    }
    public function jinit_LinuxOS_0(): this {
        $this->jinit_GenericOperatingSystem_0();
        $this->initFields_LinuxOS();
        $this->scalable = true;
        return $this;
    }
    public function isAutoHide_0(): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_LinuxOS(): void {
    \org\allbinary\logic\system\os\linux\LinuxOS::jclinit();
}

