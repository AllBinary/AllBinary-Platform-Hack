// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class OperatingSystems extends \java\lang\Object_ {
    public dynamic $LINUX = null;
    public dynamic $WINDOWS = null;
    public dynamic $SOLARIS = null;
    public dynamic $WINDOWS2000 = null;
    public dynamic $WINDOWS_NT = null;
    public dynamic $WINDOWS_10 = null;
    public dynamic $WINDOWS_11 = null;
    public dynamic $WINDOWS_VISTA = null;
    public dynamic $WINDOWS_XP = null;
    public dynamic $ANDROID = null;
    public dynamic $HARMONY = null;
    public bool $unknownSpecificOSAllowed = false;
    public static bool $jci_OperatingSystems = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OperatingSystems) {
            return;
        }
        self::$jci_OperatingSystems = true;
        self::$instance = (new \org\allbinary\logic\system\os\OperatingSystems())->jinit_OperatingSystems_0();
    }

    public function initFields_OperatingSystems(): this {
        $this->LINUX = 'Linux';
        $this->WINDOWS = 'Windows';
        $this->SOLARIS = 'Solaris';
        $this->WINDOWS2000 = 'Windows 2000';
        $this->WINDOWS_NT = 'Windows NT';
        $this->WINDOWS_10 = 'Windows 10';
        $this->WINDOWS_11 = 'Windows 11';
        $this->WINDOWS_VISTA = 'Windows Vista';
        $this->WINDOWS_XP = 'Windows XP';
        $this->ANDROID = $this->LINUX;
        $this->HARMONY = 'HarmonyOS';
        $this->unknownSpecificOSAllowed = true;
        return $this;
    }
    public function jinit_OperatingSystems_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OperatingSystems();
        return $this;
    }
    public function isUnknownSpecificOSAllowed_0(): bool {
        return $this->unknownSpecificOSAllowed;
    }
    public function setUnknownSpecificOSAllowed_1(bool $aUnknownSpecificOSAllowed): void {
        $this->unknownSpecificOSAllowed = $aUnknownSpecificOSAllowed;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OperatingSystems(): void {
    \org\allbinary\logic\system\os\OperatingSystems::jclinit();
}

