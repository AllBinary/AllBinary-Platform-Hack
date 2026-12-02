// Generated Code Do Not Modify
namespace org\allbinary\animation;

class AnimationEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_AnimationEventHandler = false;
    public static dynamic $eventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_AnimationEventHandler) {
            return;
        }
        self::$jci_AnimationEventHandler = true;
        self::$eventHandler = (new \org\allbinary\animation\AnimationEventHandler())->jinit_AnimationEventHandler_0();
    }

    public function initFields_AnimationEventHandler(): this {
        return $this;
    }
    public function jinit_AnimationEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_AnimationEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$eventHandler;
    }
}

<<__DynamicallyCallable>>
function jclinit_AnimationEventHandler(): void {
    \org\allbinary\animation\AnimationEventHandler::jclinit();
}

