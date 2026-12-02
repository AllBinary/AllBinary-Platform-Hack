// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\configuration;

class MotionGestureConfigurationFactory extends \java\lang\Object_ {
    public static bool $jci_MotionGestureConfigurationFactory = false;
    public static dynamic $config = null;

    public static function jclinit(): void {
        if (self::$jci_MotionGestureConfigurationFactory) {
            return;
        }
        self::$jci_MotionGestureConfigurationFactory = true;
        self::$config = (new \org\allbinary\input\motion\gesture\configuration\MotionGestureConfiguration())->jinit_MotionGestureConfiguration_0();
    }

    public function initFields_MotionGestureConfigurationFactory(): this {
        return $this;
    }
    public function jinit_MotionGestureConfigurationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MotionGestureConfigurationFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$config;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionGestureConfigurationFactory(): void {
    \org\allbinary\input\motion\gesture\configuration\MotionGestureConfigurationFactory::jclinit();
}

