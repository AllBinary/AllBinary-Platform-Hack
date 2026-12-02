// Generated Code Do Not Modify
namespace org\allbinary\animation\transition\shake;

class ShakeAnimationListenerFactory extends \java\lang\Object_ {
    public static bool $jci_ShakeAnimationListenerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ShakeAnimationListenerFactory) {
            return;
        }
        self::$jci_ShakeAnimationListenerFactory = true;
    }

    public function initFields_ShakeAnimationListenerFactory(): this {
        return $this;
    }

    public function jinit_ShakeAnimationListenerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShakeAnimationListenerFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return (new \org\allbinary\animation\transition\shake\NoShakeAnimationListener())->jinit_NoShakeAnimationListener_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ShakeAnimationListenerFactory(): void {
    \org\allbinary\animation\transition\shake\ShakeAnimationListenerFactory::jclinit();
}

