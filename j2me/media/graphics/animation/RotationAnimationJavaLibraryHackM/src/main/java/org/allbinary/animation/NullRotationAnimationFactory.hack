// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullRotationAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface, \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $NULL_ROTATION_ANIMATION_ARRAY = null;
    public dynamic $NULL_ANIMATION = null;
    public static bool $jci_NullRotationAnimationFactory = false;
    public static dynamic $NULL_ROTATION_ANIMATION_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_NullRotationAnimationFactory) {
            return;
        }
        self::$jci_NullRotationAnimationFactory = true;
        self::$NULL_ROTATION_ANIMATION_FACTORY = (new \org\allbinary\animation\NullRotationAnimationFactory())->jinit_NullRotationAnimationFactory_0();
    }

    public function initFields_NullRotationAnimationFactory(): this {
        $this->NULL_ROTATION_ANIMATION_ARRAY = \JR::newArray(0, null);
        $this->NULL_ANIMATION = (new \org\allbinary\animation\NullRotationAnimation2())->jinit_NullRotationAnimation2_0();
        return $this;
    }
    public function jinit_NullRotationAnimationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullRotationAnimationFactory();
        return $this;
    }
    public static function getFactoryInstance_0(): dynamic {
        return self::$NULL_ROTATION_ANIMATION_FACTORY;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return $this->NULL_ANIMATION;
    }
    public function getInstanceAnimation_1(dynamic $animationInterface): dynamic {
        return $this->NULL_ANIMATION;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRotationAnimationFactory(): void {
    \org\allbinary\animation\NullRotationAnimationFactory::jclinit();
}

