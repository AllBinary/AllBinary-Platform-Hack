// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class GameInputMotionEventProcessorFactory extends \java\lang\Object_ {
    public static bool $jci_GameInputMotionEventProcessorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputMotionEventProcessorFactory) {
            return;
        }
        self::$jci_GameInputMotionEventProcessorFactory = true;
    }

    public function initFields_GameInputMotionEventProcessorFactory(): this {
        return $this;
    }

    public function jinit_GameInputMotionEventProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputMotionEventProcessorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $SDK_VERSION = \org\allbinary\android\AndroidInfoFactory::getInstance_0()->getVersion_0();
        if (($SDK_VERSION <= 4)) {
            return \org\allbinary\android\input\motion\api1\GameInputMotionEventProcessorAPI1::getInstance_0();
        } else {
            return \org\allbinary\android\input\motion\api5\GameInputMotionEventProcessorAPI5::getInstance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMotionEventProcessorFactory(): void {
    \org\allbinary\android\input\motion\GameInputMotionEventProcessorFactory::jclinit();
}

