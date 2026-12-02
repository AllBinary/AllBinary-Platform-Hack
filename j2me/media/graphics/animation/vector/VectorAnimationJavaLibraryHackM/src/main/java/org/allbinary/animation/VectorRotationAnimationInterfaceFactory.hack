// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorRotationAnimationInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $currentPoints = null;
    public dynamic $basicColor = null;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_VectorRotationAnimationInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_VectorRotationAnimationInterfaceFactory) {
            return;
        }
        self::$jci_VectorRotationAnimationInterfaceFactory = true;
    }

    public function initFields_VectorRotationAnimationInterfaceFactory(): this {
        $this->currentPoints = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY_ARRAY;
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        return $this;
    }
    public function jinit_VectorRotationAnimationInterfaceFactory_3(dynamic $currentPoints, dynamic $basicColor, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_VectorRotationAnimationInterfaceFactory();
        $this->currentPoints = $currentPoints;
        $this->setBasicColorP_1($basicColor);
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        return (new \org\allbinary\animation\VectorRotationAnimation())->jinit_VectorRotationAnimation_3($this->currentPoints, $this->getBasicColorP_0(), $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorRotationAnimationInterfaceFactory(): void {
    \org\allbinary\animation\VectorRotationAnimationInterfaceFactory::jclinit();
}

