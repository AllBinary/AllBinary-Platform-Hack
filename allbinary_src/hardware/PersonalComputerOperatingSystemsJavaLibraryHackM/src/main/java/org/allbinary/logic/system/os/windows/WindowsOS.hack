// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os\windows;

class WindowsOS extends \org\allbinary\logic\system\os\GenericOperatingSystem {
    public static bool $jci_WindowsOS = false;

    public static function jclinit(): void {
        if (self::$jci_WindowsOS) {
            return;
        }
        self::$jci_WindowsOS = true;
    }

    public function initFields_WindowsOS(): this {
        return $this;
    }
    public function jinit_WindowsOS_0(): this {
        $this->jinit_GenericOperatingSystem_0();
        $this->initFields_WindowsOS();
        $this->scalable = true;
        return $this;
    }
    public function isAutoHide_0(): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_WindowsOS(): void {
    \org\allbinary\logic\system\os\windows\WindowsOS::jclinit();
}

