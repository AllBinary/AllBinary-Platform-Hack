// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware;

class HardwareFactory extends \java\lang\Object_ {
    public static bool $jci_HardwareFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HardwareFactory) {
            return;
        }
        self::$jci_HardwareFactory = true;
        self::$instance = (new \org\allbinary\logic\system\hardware\HardwareFactory())->jinit_HardwareFactory_0();
    }

    public function initFields_HardwareFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HardwareFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HardwareFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $os): dynamic {
        try {
            $operatingSystems = \org\allbinary\logic\system\os\OperatingSystems::getInstance_0();
            if ((\JS::compareTo_1($os->getName_0(), $operatingSystems->LINUX) == 0)) {
                return (new \org\allbinary\logic\system\hardware\linux\LinuxHardware())->jinit_LinuxHardware_0();
            } else if ((\JS::indexOf_1($os->getName_0(), $operatingSystems->WINDOWS) >= 0)) {
                return (new \org\allbinary\logic\system\hardware\windows\WindowsHardware())->jinit_WindowsHardware_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Hardware Imp for: ' . \JR::s($os->getName_0()))));
        } catch (\Throwable $jxN68203) {
            $jcN68203 = \JR::caught($jxN68203);
            if (($jcN68203 is \java\lang\Exception)) {
                $e = $jcN68203;
            throw \JR::t($e);
            } else {
                throw $jxN68203;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HardwareFactory(): void {
    \org\allbinary\logic\system\hardware\HardwareFactory::jclinit();
}

