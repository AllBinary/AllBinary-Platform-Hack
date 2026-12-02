// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class ActivityFractureInputUtilFactory extends \java\lang\Object_ {
    public static bool $jci_ActivityFractureInputUtilFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ActivityFractureInputUtilFactory) {
            return;
        }
        self::$jci_ActivityFractureInputUtilFactory = true;
    }

    public function initFields_ActivityFractureInputUtilFactory(): this {
        return $this;
    }

    public function jinit_ActivityFractureInputUtilFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ActivityFractureInputUtilFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $SDK_VERSION = \org\allbinary\android\AndroidInfoFactory::getInstance_0()->getVersion_0();
        if (($SDK_VERSION <= 4)) {
            return \org\allbinary\android\api1\ActivityFractureUtilAPI1::getInstance_0();
        } else if (($SDK_VERSION <= 15)) {
            return \org\allbinary\android\api5\ActivityFractureUtilAPI5::getInstance_0();
        } else if (($SDK_VERSION <= 16)) {
            return \org\allbinary\android\api16\ActivityFractureUtilAPI16::getInstance_0();
        } else {
            return \org\allbinary\android\api19\ActivityFractureUtilAPI19::getInstance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ActivityFractureInputUtilFactory(): void {
    \org\allbinary\android\input\motion\ActivityFractureInputUtilFactory::jclinit();
}

