// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot;

class TempInputRobotNames extends \java\lang\Object_ {
    public static bool $jci_TempInputRobotNames = false;
    public static dynamic $LOW_NAME = 'Low Level';
    public static dynamic $SYS_NAME = 'System Drivers';
    public static dynamic $DX_NAME = 'DirectX';

    public static function jclinit(): void {
        if (self::$jci_TempInputRobotNames) {
            return;
        }
        self::$jci_TempInputRobotNames = true;
    }

    public function initFields_TempInputRobotNames(): this {
        return $this;
    }
    public function jinit_TempInputRobotNames_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TempInputRobotNames();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TempInputRobotNames(): void {
    \org\allbinary\input\automation\robot\TempInputRobotNames::jclinit();
}

