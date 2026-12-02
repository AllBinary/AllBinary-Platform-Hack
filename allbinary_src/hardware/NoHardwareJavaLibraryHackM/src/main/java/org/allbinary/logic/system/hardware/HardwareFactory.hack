// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware;

class HardwareFactory extends \java\lang\Object_ {
    public dynamic $SINGLETON = null;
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
        $this->SINGLETON = \org\allbinary\logic\system\hardware\NoHardware::getInstance_0();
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
    public function getInstance_1(dynamic $os): dynamic {
        try {
            return $this->SINGLETON;
        } catch (\Throwable $jxN66934) {
            $jcN66934 = \JR::caught($jxN66934);
            if (($jcN66934 is \java\lang\Exception)) {
                $e = $jcN66934;
            throw \JR::t($e);
            } else {
                throw $jxN66934;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HardwareFactory(): void {
    \org\allbinary\logic\system\hardware\HardwareFactory::jclinit();
}

