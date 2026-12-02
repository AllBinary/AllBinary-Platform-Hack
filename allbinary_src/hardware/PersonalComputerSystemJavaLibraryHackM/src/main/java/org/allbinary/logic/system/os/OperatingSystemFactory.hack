// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class OperatingSystemFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $genericOperatingSystem = null;
    public bool $hasDetected = false;
    public static bool $jci_OperatingSystemFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OperatingSystemFactory) {
            return;
        }
        self::$jci_OperatingSystemFactory = true;
        self::$instance = (new \org\allbinary\logic\system\os\OperatingSystemFactory())->jinit_OperatingSystemFactory_0();
    }

    public function initFields_OperatingSystemFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->genericOperatingSystem = \org\allbinary\logic\system\os\NoOperatingSystem::$NO_OPERATING_SYSTEM;
        $this->hasDetected = false;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_OperatingSystemFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OperatingSystemFactory();
        return $this;
    }
    public function getOperatingSystemInstance_0(): dynamic {
        try {
            $operatingSystems = \org\allbinary\logic\system\os\OperatingSystems::getInstance_0();
            $systemProperties = \org\allbinary\logic\system\os\SystemProperties::getInstance_0();
            $osName = $systemProperties->getName_0();
            $osArch = $systemProperties->getArch_0();
            $osVersion = $systemProperties->getVersion_0();
            if ((!$this->hasDetected)) {
                $this->logUtil->putF_3(('osName: ' . \JR::s($osName)), $this, $this->commonStrings->GET_INSTANCE);
                $this->hasDetected = true;
                if ((\JS::indexOf_1($osName, $operatingSystems->LINUX) >= 0)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                        $this->logUtil->putF_3('Found a Linux OS', $this, $this->commonStrings->GET_INSTANCE);
                    }
                    $this->genericOperatingSystem = \org\allbinary\logic\system\os\linux\LinuxOperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
                } else if ((\JS::indexOf_1($osName, $operatingSystems->WINDOWS) >= 0)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                        $this->logUtil->putF_3('Found a Windows OS', $this, $this->commonStrings->GET_INSTANCE);
                    }
                    $this->genericOperatingSystem = \org\allbinary\logic\system\os\windows\WindowsOperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
                } else if ((\JS::indexOf_1($osName, $operatingSystems->SOLARIS) >= 0)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                        $this->logUtil->putF_3('Found a Solaris OS', $this, $this->commonStrings->GET_INSTANCE);
                    }
                    $this->genericOperatingSystem = \org\allbinary\logic\system\os\solaris\SolarisOperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('OS Not Supported: ')->append_1($osName)->toString_0()));
                }
                $log = \org\allbinary\logic\communication\log\LogFactory::getInstanceF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('OperatingSystem Info: ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->genericOperatingSystem))->toString_0(), $this, $this->commonStrings->GET_INSTANCE);
                \java\lang\System::$out->println_1($log->toString_0());
                $this->logUtil->putL_1($log);
            }
            return $this->genericOperatingSystem;
        } catch (\Throwable $jxN69967) {
            $jcN69967 = \JR::caught($jxN69967);
            if (($jcN69967 is \java\lang\Exception)) {
                $e = $jcN69967;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return \org\allbinary\logic\system\os\NoOperatingSystem::$NO_OPERATING_SYSTEM;
            } else {
                throw $jxN69967;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OperatingSystemFactory(): void {
    \org\allbinary\logic\system\os\OperatingSystemFactory::jclinit();
}

