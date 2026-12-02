// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Usb extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\UsbInterface {
    public dynamic $data = null;
    public static bool $jci_Usb = false;

    public static function jclinit(): void {
        if (self::$jci_Usb) {
            return;
        }
        self::$jci_Usb = true;
    }

    public function initFields_Usb(): this {
        return $this;
    }
    public function jinit_Usb_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Usb();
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
function jclinit_Usb(): void {
    \org\allbinary\logic\system\hardware\components\linux\Usb::jclinit();
}

