// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\windows;

class WindowsHardware extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\HardwareInterface {
    public static bool $jci_WindowsHardware = false;

    public static function jclinit(): void {
        if (self::$jci_WindowsHardware) {
            return;
        }
        self::$jci_WindowsHardware = true;
    }

    public function initFields_WindowsHardware(): this {
        return $this;
    }
    public function jinit_WindowsHardware_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WindowsHardware();
        return $this;
    }
    public function getMultimedia_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getBridge_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCpu_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getEthernet_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getFireWire_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHardDriveController_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHardDrive_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getMachineAccessControlAddress_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getMonitor_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getUsb_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getVideo_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getComponent_1(int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function toString_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function compareTo_1(dynamic $hardwareInterface): bool {
        return true;
    }
    public function difference_1(dynamic $hardwareInterface): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
}

<<__DynamicallyCallable>>
function jclinit_WindowsHardware(): void {
    \org\allbinary\logic\system\hardware\windows\WindowsHardware::jclinit();
}

