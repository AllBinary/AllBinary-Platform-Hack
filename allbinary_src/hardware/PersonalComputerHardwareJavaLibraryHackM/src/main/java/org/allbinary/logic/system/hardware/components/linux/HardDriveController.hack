// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class HardDriveController extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\HardDriveControllerInterface {
    public dynamic $data = null;
    public static bool $jci_HardDriveController = false;

    public static function jclinit(): void {
        if (self::$jci_HardDriveController) {
            return;
        }
        self::$jci_HardDriveController = true;
    }

    public function initFields_HardDriveController(): this {
        return $this;
    }
    public function jinit_HardDriveController_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_HardDriveController();
        $this->data = $data;
        return $this;
    }
    public function compareTo_1(dynamic $componentInterface): bool {
        return true;
    }
    public function toString_0(): dynamic {
        return $this->data;
    }
}

<<__DynamicallyCallable>>
function jclinit_HardDriveController(): void {
    \org\allbinary\logic\system\hardware\components\linux\HardDriveController::jclinit();
}

