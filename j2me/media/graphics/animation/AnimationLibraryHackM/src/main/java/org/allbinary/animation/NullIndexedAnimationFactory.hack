// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullIndexedAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface, \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $NULL_ANIMATION = null;
    public static bool $jci_NullIndexedAnimationFactory = false;
    public static dynamic $NULL_INDEXED_ANIMATION_ARRAY = null;
    public static dynamic $NULL_INDEXED_ANIMATION_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_NullIndexedAnimationFactory) {
            return;
        }
        self::$jci_NullIndexedAnimationFactory = true;
        self::$NULL_INDEXED_ANIMATION_ARRAY = \JR::newArray(0, null);
        self::$NULL_INDEXED_ANIMATION_FACTORY = (new \org\allbinary\animation\NullIndexedAnimationFactory())->jinit_NullIndexedAnimationFactory_0();
    }

    public function initFields_NullIndexedAnimationFactory(): this {
        $this->NULL_ANIMATION = (new \org\allbinary\animation\NullIndexedAnimationInner())->jinit_NullIndexedAnimationInner_0();
        return $this;
    }
    public function jinit_NullIndexedAnimationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullIndexedAnimationFactory();
        return $this;
    }
    public static function getFactoryInstance_0(): dynamic {
        return self::$NULL_INDEXED_ANIMATION_FACTORY;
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
function jclinit_NullIndexedAnimationFactory(): void {
    \org\allbinary\animation\NullIndexedAnimationFactory::jclinit();
}

