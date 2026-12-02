// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class OperatingSystemFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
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
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            $systemProperties = \org\allbinary\logic\system\os\SystemProperties::getInstance_0();
            $osName = $systemProperties->getName_0();
            if ((!$this->hasDetected)) {
                $this->hasDetected = true;
                if ((\JS::indexOf_1($osName, \org\allbinary\logic\system\os\OperatingSystems::getInstance_0()->ANDROID) >= 0)) {
                    $this->logUtil->putF_3('Found a Android OS', $this, $commonStrings->GET_INSTANCE);
                    $this->genericOperatingSystem = \org\allbinary\logic\system\os\android\AndroidOperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
                    $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Operating System Info: ')->append_1($this->genericOperatingSystem->toString_0())->toString_0(), $this, $commonStrings->GET_INSTANCE);
                } else if ((\JS::indexOf_1($osName, \org\allbinary\logic\system\os\OperatingSystems::getInstance_0()->HARMONY) >= 0)) {
                    $this->logUtil->putF_3('Found a Harmony OS', $this, $commonStrings->GET_INSTANCE);
                    $this->genericOperatingSystem = \org\allbinary\logic\system\os\android\AndroidOperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
                    $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Operating System Info: ')->append_1($this->genericOperatingSystem->toString_0())->toString_0(), $this, $commonStrings->GET_INSTANCE);
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('OS Not Supported: ')->append_1($osName)->toString_0()));
                }
            }
        } catch (\Throwable $jxN68409) {
            $jcN68409 = \JR::caught($jxN68409);
            if (($jcN68409 is \java\lang\Exception)) {
                $e = $jcN68409;
            $this->genericOperatingSystem = \org\allbinary\logic\system\os\NoOperatingSystem::$NO_OPERATING_SYSTEM;
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            } else {
                throw $jxN68409;
            }
        }
        return $this->genericOperatingSystem;
    }
}

<<__DynamicallyCallable>>
function jclinit_OperatingSystemFactory(): void {
    \org\allbinary\logic\system\os\OperatingSystemFactory::jclinit();
}

