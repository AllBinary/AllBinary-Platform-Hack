// Generated Code Do Not Modify
namespace org\allbinary\logic\control\contraints\display\browser;

class DisplayInBrowserContraints extends \java\lang\Object_ implements \org\allbinary\logic\control\contraints\display\browser\DisplayInBrowserContraintsInterface {
    public bool $frameable = false;
    public bool $mountable = false;
    public bool $quickFrameable = false;
    public dynamic $mountedLink = null;
    public static bool $jci_DisplayInBrowserContraints = false;

    public static function jclinit(): void {
        if (self::$jci_DisplayInBrowserContraints) {
            return;
        }
        self::$jci_DisplayInBrowserContraints = true;
    }

    public function initFields_DisplayInBrowserContraints(): this {
        return $this;
    }
    public function jinit_DisplayInBrowserContraints_1(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_DisplayInBrowserContraints();
        return $this;
    }
    public function isMountable_0(): bool {
        return $this->mountable;
    }
    public function setMountable_1(bool $mountable): void {
        $this->mountable = $mountable;
    }
    public function isFrameable_0(): bool {
        return $this->frameable;
    }
    public function setFrameable_1(bool $frameable): void {
        $this->frameable = $frameable;
    }
    public function isQuickFrameable_0(): bool {
        return $this->quickFrameable;
    }
    public function setQuickFrameable_1(bool $quickFrameable): void {
        $this->quickFrameable = $quickFrameable;
    }
    public function getMountedLink_0(): dynamic {
        return $this->mountedLink;
    }
    public function setMountedLink_1(dynamic $mountedLink): void {
        $this->mountedLink = $mountedLink;
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplayInBrowserContraints(): void {
    \org\allbinary\logic\control\contraints\display\browser\DisplayInBrowserContraints::jclinit();
}

