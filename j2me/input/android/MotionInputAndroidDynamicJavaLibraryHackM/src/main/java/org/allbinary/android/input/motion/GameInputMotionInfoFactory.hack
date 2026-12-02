// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class GameInputMotionInfoFactory extends \java\lang\Object_ {
    public static bool $jci_GameInputMotionInfoFactory = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputMotionInfoFactory) {
            return;
        }
        self::$jci_GameInputMotionInfoFactory = true;
    }

    public function initFields_GameInputMotionInfoFactory(): this {
        return $this;
    }

    public function jinit_GameInputMotionInfoFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputMotionInfoFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $SDK_VERSION = \org\allbinary\android\AndroidInfoFactory::getInstance_0()->getVersion_0();
        if (($SDK_VERSION <= 4)) {
            return \org\allbinary\android\input\motion\api1\GameInputMotionInfoAPI1::getInstance_0();
        } else {
            return \org\allbinary\android\input\motion\api5\GameInputMotionInfoAPI5::getInstance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMotionInfoFactory(): void {
    \org\allbinary\android\input\motion\GameInputMotionInfoFactory::jclinit();
}

