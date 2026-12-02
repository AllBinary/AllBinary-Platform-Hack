// Generated Code Do Not Modify
namespace org\allbinary\animation;

class NullAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface, \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $NULL_ANIMATION = null;
    public dynamic $EMPTY_ARRAY = null;
    public static bool $jci_NullAnimationFactory = false;
    public static dynamic $NULL_NOT_FOR_USE_ANIMATION_FACTORY = null;
    public static dynamic $NULL_ANIMATION_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_NullAnimationFactory) {
            return;
        }
        self::$jci_NullAnimationFactory = true;
        self::$NULL_NOT_FOR_USE_ANIMATION_FACTORY = (new \org\allbinary\animation\NullAnimationFactory())->jinit_NullAnimationFactory_0();
        self::$NULL_ANIMATION_FACTORY = (new \org\allbinary\animation\NullAnimationFactory())->jinit_NullAnimationFactory_0();
    }

    public function initFields_NullAnimationFactory(): this {
        $this->NULL_ANIMATION = (new \org\allbinary\animation\NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1())->jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0();
        $this->EMPTY_ARRAY = \JR::newArray(0, null);
        return $this;
    }
    public function jinit_NullAnimationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullAnimationFactory();
        return $this;
    }
    public static function getFactoryInstance_0(): dynamic {
        return self::$NULL_ANIMATION_FACTORY;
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

class NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 extends \org\allbinary\animation\Animation {
    public static bool $jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 = false;

    public static function jclinit(): void {
        if (self::$jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1) {
            return;
        }
        self::$jci_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 = true;
    }

    public function initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1(): this {
        return $this;
    }
        public function jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0(): this {
            $this->jinit_Animation_0();
            $this->initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1();
            return $this;
        }
        public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        }
}

<<__DynamicallyCallable>>
function jclinit_NullAnimationFactory(): void {
    \org\allbinary\animation\NullAnimationFactory::jclinit();
    \org\allbinary\animation\NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1::jclinit();
}

