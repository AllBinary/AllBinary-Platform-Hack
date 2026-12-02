// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class MachineAccessControlAddress extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\MachineAccessControlAddressInterface {
    public static bool $jci_MachineAccessControlAddress = false;

    public static function jclinit(): void {
        if (self::$jci_MachineAccessControlAddress) {
            return;
        }
        self::$jci_MachineAccessControlAddress = true;
    }

    public function initFields_MachineAccessControlAddress(): this {
        return $this;
    }
    public function jinit_MachineAccessControlAddress_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MachineAccessControlAddress();
        return $this;
    }
    public function compareTo_1(dynamic $componentInterface): bool {
        return true;
    }
    public function toString_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
}

<<__DynamicallyCallable>>
function jclinit_MachineAccessControlAddress(): void {
    \org\allbinary\logic\system\hardware\components\linux\MachineAccessControlAddress::jclinit();
}

