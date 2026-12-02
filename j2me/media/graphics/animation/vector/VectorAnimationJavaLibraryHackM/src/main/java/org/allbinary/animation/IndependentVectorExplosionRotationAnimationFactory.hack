// Generated Code Do Not Modify
namespace org\allbinary\animation;

class IndependentVectorExplosionRotationAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $framePoints = null;
    public dynamic $vectorInfo = null;
    public dynamic $basicColor = null;
    public dynamic $vectorAnimationFactoryInterface = null;
    public dynamic $vectorExplosionGenerator = null;
    public static bool $jci_IndependentVectorExplosionRotationAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_IndependentVectorExplosionRotationAnimationFactory) {
            return;
        }
        self::$jci_IndependentVectorExplosionRotationAnimationFactory = true;
    }

    public function initFields_IndependentVectorExplosionRotationAnimationFactory(): this {
        $this->framePoints = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY_ARRAY;
        $this->vectorExplosionGenerator = \org\allbinary\animation\VectorExplosionGenerator::getInstance_0();
        return $this;
    }
    public function jinit_IndependentVectorExplosionRotationAnimationFactory_3(dynamic $vectorInfo, dynamic $basicColor, dynamic $vectorAnimationFactoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_IndependentVectorExplosionRotationAnimationFactory();
        $this->vectorInfo = $vectorInfo;
        $this->basicColor = $basicColor;
        $this->vectorAnimationFactoryInterface = $vectorAnimationFactoryInterface;
        $this->init_0();
        return $this;
    }
    public function init_0(): void {
        $this->framePoints = \org\allbinary\animation\VectorRotationGenerator::getInstance_0()->getInstance_1($this->vectorInfo);
    }
    public function getInstanceAnimation_1(dynamic $animationInterface): dynamic {
        $frame = 0;
        if (($animationInterface !== null)) {
            $rotationAnimationInterface = $animationInterface;
            $frame = $rotationAnimationInterface->getFrame_0();
        }
        $points = $this->vectorExplosionGenerator->getInstance_3($this->framePoints->a[$frame], 6, $this->vectorExplosionGenerator->ROTATION);
        return $this->vectorAnimationFactoryInterface->getInstance_2($points, $this->basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_IndependentVectorExplosionRotationAnimationFactory(): void {
    \org\allbinary\animation\IndependentVectorExplosionRotationAnimationFactory::jclinit();
}

