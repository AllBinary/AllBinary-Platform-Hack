// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class ActivityFractureControllerUtilFactory extends \java\lang\Object_ {
    public static bool $jci_ActivityFractureControllerUtilFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ActivityFractureControllerUtilFactory) {
            return;
        }
        self::$jci_ActivityFractureControllerUtilFactory = true;
    }

    public function initFields_ActivityFractureControllerUtilFactory(): this {
        return $this;
    }

    public function jinit_ActivityFractureControllerUtilFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ActivityFractureControllerUtilFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $SDK_VERSION = \org\allbinary\android\AndroidInfoFactory::getInstance_0()->getVersion_0();
        if (($SDK_VERSION <= 8)) {
            return \org\allbinary\game\input\AndroidAPI1KeyFactory::getInstance_0();
        } else if (($SDK_VERSION <= 11)) {
            return \org\allbinary\game\input\AndroidAPI9KeyFactory::getInstance_0();
        } else {
            return \org\allbinary\game\input\AndroidAPI12KeyFactory::getAPI12Instance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ActivityFractureControllerUtilFactory(): void {
    \org\allbinary\game\input\ActivityFractureControllerUtilFactory::jclinit();
}

