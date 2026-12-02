// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class SystemProperties extends \java\lang\Object_ {
    public static bool $jci_SystemProperties = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SystemProperties) {
            return;
        }
        self::$jci_SystemProperties = true;
        self::$instance = (new \org\allbinary\logic\system\os\SystemProperties())->jinit_SystemProperties_0();
    }

    public function initFields_SystemProperties(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SystemProperties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SystemProperties();
        return $this;
    }
    public function getName_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getArch_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getVersion_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getUserHomePath_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SystemProperties(): void {
    \org\allbinary\logic\system\os\SystemProperties::jclinit();
}

