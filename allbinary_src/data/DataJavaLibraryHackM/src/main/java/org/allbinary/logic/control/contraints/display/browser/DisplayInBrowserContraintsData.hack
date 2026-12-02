// Generated Code Do Not Modify
namespace org\allbinary\logic\control\contraints\display\browser;

class DisplayInBrowserContraintsData extends \java\lang\Object_ {
    public static bool $jci_DisplayInBrowserContraintsData = false;
    public static dynamic $NAME = 'DISPLAYBROWSERCONSTRAINTS_NAME';
    public static dynamic $FRAMEABLE = 'DISPLAYBROWSERCONSTRAINTS_FRAMEABLE';
    public static dynamic $MOUNTABLE = 'DISPLAYBROWSERCONSTRAINTS_MOUNTABLE';
    public static dynamic $QUICKFRAMEABLE = 'DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE';
    public static dynamic $MOUNTABLELINK = 'DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK';

    public static function jclinit(): void {
        if (self::$jci_DisplayInBrowserContraintsData) {
            return;
        }
        self::$jci_DisplayInBrowserContraintsData = true;
    }

    public function initFields_DisplayInBrowserContraintsData(): this {
        return $this;
    }
    public function jinit_DisplayInBrowserContraintsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DisplayInBrowserContraintsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplayInBrowserContraintsData(): void {
    \org\allbinary\logic\control\contraints\display\browser\DisplayInBrowserContraintsData::jclinit();
}

