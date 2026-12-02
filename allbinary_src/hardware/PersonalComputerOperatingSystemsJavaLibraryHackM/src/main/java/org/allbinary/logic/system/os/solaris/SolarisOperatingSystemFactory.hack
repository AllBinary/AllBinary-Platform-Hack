// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os\solaris;

class SolarisOperatingSystemFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_SolarisOperatingSystemFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SolarisOperatingSystemFactory) {
            return;
        }
        self::$jci_SolarisOperatingSystemFactory = true;
        self::$instance = (new \org\allbinary\logic\system\os\solaris\SolarisOperatingSystemFactory())->jinit_SolarisOperatingSystemFactory_0();
    }

    public function initFields_SolarisOperatingSystemFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SolarisOperatingSystemFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SolarisOperatingSystemFactory();
        return $this;
    }
    public function getOperatingSystemInstance_0(): dynamic {
        try {
            $operatingSystems = \org\allbinary\logic\system\os\OperatingSystems::getInstance_0();
            $osName = \org\allbinary\logic\system\os\SystemProperties::getInstance_0()->getName_0();
            $operatingSystemInterface = \JR::nul();
            if ((\JS::compareTo_1($osName, $operatingSystems->SOLARIS) == 0)) {
                $operatingSystemInterface = (new \org\allbinary\logic\system\os\solaris\SolarisOS())->jinit_SolarisOS_0();
            } else {
                if ($operatingSystems->isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = (new \org\allbinary\logic\system\os\solaris\SolarisOS())->jinit_SolarisOS_0();
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Specific Solaris OS Not Supported: ' . \JR::s($osName))));
                }
            }
            return $operatingSystemInterface;
        } catch (\Throwable $jxN69068) {
            $jcN69068 = \JR::caught($jxN69068);
            if (($jcN69068 is \java\lang\Exception)) {
                $e = $jcN69068;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return \org\allbinary\logic\system\os\NoOperatingSystem::$NO_OPERATING_SYSTEM;
            } else {
                throw $jxN69068;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SolarisOperatingSystemFactory(): void {
    \org\allbinary\logic\system\os\solaris\SolarisOperatingSystemFactory::jclinit();
}

