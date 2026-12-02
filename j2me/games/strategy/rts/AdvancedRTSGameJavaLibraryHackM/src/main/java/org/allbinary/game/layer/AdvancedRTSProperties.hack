// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AdvancedRTSProperties extends \java\lang\Object_ {
    public dynamic $shakeListener = null;
    public dynamic $vibration = null;
    public int $duration = 0;
    public dynamic $waypointBehaviorBase = null;
    public static bool $jci_AdvancedRTSProperties = false;

    public static function jclinit(): void {
        if (self::$jci_AdvancedRTSProperties) {
            return;
        }
        self::$jci_AdvancedRTSProperties = true;
    }

    public function initFields_AdvancedRTSProperties(): this {
        return $this;
    }
    public static function createPropertiesSimulated_0(): dynamic {
        return (new \org\allbinary\game\layer\AdvancedRTSProperties())->jinit_AdvancedRTSProperties_4(\org\allbinary\animation\transition\shake\NoShakeAnimationListener::$NO_SHAKE_ANIMATION_LISTENER, \org\allbinary\media\AllBinaryNoVibration::$NO_VIBRATION, 0, (new \org\allbinary\game\layer\WaypointBehaviorBase())->jinit_WaypointBehaviorBase_0());
    }
    public static function createProperties_0(): dynamic {
        return (new \org\allbinary\game\layer\AdvancedRTSProperties())->jinit_AdvancedRTSProperties_4(\org\allbinary\animation\transition\shake\ShakeAnimationListenerFactory::getInstance_0(), \org\allbinary\media\AllBinaryVibration::getInstance_0(), \JR::arith('MULTIPLY', \JV::intValue_0(\org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->VIBRATION->getValue_0()), 100), (new \org\allbinary\game\layer\WaypointBehaviorBase())->jinit_WaypointBehaviorBase_0());
    }
    public function jinit_AdvancedRTSProperties_4(dynamic $shakeListener, dynamic $vibration, int $duration, dynamic $waypointBehaviorBase): this {
        $this->jinit_Object_0();
        $this->initFields_AdvancedRTSProperties();
        $this->shakeListener = $shakeListener;
        $this->vibration = $vibration;
        $this->duration = $duration;
        $this->waypointBehaviorBase = $waypointBehaviorBase;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvancedRTSProperties(): void {
    \org\allbinary\game\layer\AdvancedRTSProperties::jclinit();
}

