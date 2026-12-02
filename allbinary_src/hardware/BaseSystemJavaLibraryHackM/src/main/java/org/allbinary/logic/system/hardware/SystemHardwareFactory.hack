// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware;

class SystemHardwareFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $hardwareInterface = null;
    public static bool $jci_SystemHardwareFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SystemHardwareFactory) {
            return;
        }
        self::$jci_SystemHardwareFactory = true;
        self::$instance = (new \org\allbinary\logic\system\hardware\SystemHardwareFactory())->jinit_SystemHardwareFactory_0();
    }

    public function initFields_SystemHardwareFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->hardwareInterface = \org\allbinary\logic\system\hardware\NoHardware::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SystemHardwareFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SystemHardwareFactory();
        return $this;
    }
    public function getInstance_1(dynamic $operatingSystemInterface): dynamic {
        try {
            if ((\JR::same($this->hardwareInterface, \org\allbinary\logic\system\hardware\NoHardware::getInstance_0()))) {
                $this->hardwareInterface = \org\allbinary\logic\system\hardware\HardwareFactory::getInstance_0()->getInstance_1($operatingSystemInterface);
            }
            $this->logUtil->putF_3('Found Hardware', $this, $this->commonStrings->CONSTRUCTOR);
        } catch (\Throwable $jxN68505) {
            $jcN68505 = \JR::caught($jxN68505);
            if (($jcN68505 is \java\lang\Exception)) {
                $e = $jcN68505;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN68505;
            }
        }
        return $this->hardwareInterface;
    }
    public static function static_toString_0(): dynamic {
        $systemHardwareFactory = \org\allbinary\logic\system\hardware\SystemHardwareFactory::getInstance_0();
        $osBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $osBuffer->append_1("Hardware Info: \n");
        if (($systemHardwareFactory->hardwareInterface !== null)) {
            $osBuffer->append_1(\JV::toString_0($systemHardwareFactory->hardwareInterface));
        } else {
            $osBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING);
        }
        return $osBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SystemHardwareFactory(): void {
    \org\allbinary\logic\system\hardware\SystemHardwareFactory::jclinit();
}

