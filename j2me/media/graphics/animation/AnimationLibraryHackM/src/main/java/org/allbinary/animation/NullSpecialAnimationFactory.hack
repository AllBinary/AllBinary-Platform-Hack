// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullSpecialAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface, \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public static bool $jci_NullSpecialAnimationFactory = false;
    public static dynamic $NULL_SPECIAL_ANIMATION_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_NullSpecialAnimationFactory) {
            return;
        }
        self::$jci_NullSpecialAnimationFactory = true;
        self::$NULL_SPECIAL_ANIMATION_FACTORY = (new \org\allbinary\animation\NullSpecialAnimationFactory())->jinit_NullSpecialAnimationFactory_0();
    }

    public function initFields_NullSpecialAnimationFactory(): this {
        return $this;
    }
    public function jinit_NullSpecialAnimationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullSpecialAnimationFactory();
        return $this;
    }
    public static function getFactoryInstance_0(): dynamic {
        return self::$NULL_SPECIAL_ANIMATION_FACTORY;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return \org\allbinary\animation\special\SpecialAnimation::getInstance_0();
    }
    public function getInstanceAnimation_1(dynamic $animationInterface): dynamic {
        return \org\allbinary\animation\special\SpecialAnimation::getInstance_0();
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullSpecialAnimationFactory(): void {
    \org\allbinary\animation\NullSpecialAnimationFactory::jclinit();
}

