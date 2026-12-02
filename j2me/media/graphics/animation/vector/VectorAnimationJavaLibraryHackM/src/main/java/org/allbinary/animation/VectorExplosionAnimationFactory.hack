// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorExplosionAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $vectorExplosionGenerator = null;
    public dynamic $basicColor = null;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_VectorExplosionAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_VectorExplosionAnimationFactory) {
            return;
        }
        self::$jci_VectorExplosionAnimationFactory = true;
    }

    public function initFields_VectorExplosionAnimationFactory(): this {
        $this->vectorExplosionGenerator = \org\allbinary\animation\VectorExplosionGenerator::getInstance_0();
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        return $this;
    }
    public function jinit_VectorExplosionAnimationFactory_2(dynamic $basicColor, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_VectorExplosionAnimationFactory();
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function getInstanceAnimation_1(dynamic $animationInterface): dynamic {
        $vectorRotationAnimationInterface = $animationInterface;
        $frame = $vectorRotationAnimationInterface->getFrame_0();
        $framePoints = $vectorRotationAnimationInterface->getPoints_1($frame);
        $points = $this->vectorExplosionGenerator->getInstance_3($framePoints, 6, $this->vectorExplosionGenerator->ROTATION);
        return (new \org\allbinary\animation\VectorRotationAnimation())->jinit_VectorRotationAnimation_3($points, $this->getBasicColorP_0(), $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorExplosionAnimationFactory(): void {
    \org\allbinary\animation\VectorExplosionAnimationFactory::jclinit();
}

