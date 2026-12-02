// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageRotationAnimationFactory extends \org\allbinary\animation\image\BaseImageAnimationFactory {
    public int $angleIncrement = 0;
    public static bool $jci_ImageRotationAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ImageRotationAnimationFactory) {
            return;
        }
        self::$jci_ImageRotationAnimationFactory = true;
    }

    public function initFields_ImageRotationAnimationFactory(): this {
        return $this;
    }
    public function jinit_ImageRotationAnimationFactory_7(dynamic $image, int $width, int $height, int $dx, int $dy, int $angleIncrement, dynamic $animationBehaviorFactory): this {
        $this->jinit_BaseImageAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        $this->initFields_ImageRotationAnimationFactory();
        $this->angleIncrement = $angleIncrement;
        $this->animationFactoryInitializationVisitor->dx = $dx;
        $this->animationFactoryInitializationVisitor->dy = $dy;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        if ((($this->animationFactoryInitializationVisitor->dx != 0) || ($this->animationFactoryInitializationVisitor->dy != 0))) {
            $this->animationFactoryImageScaleUtil->processAdjust_1($this);
            return (new \org\allbinary\animation\image\AdjustedImageBaseRotationAnimation())->jinit_AdjustedImageBaseRotationAnimation_6($this->getImage_0(), \org\allbinary\math\AngleInfo::getInstance_1($this->angleIncrement), \org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, $this->animationFactoryInitializationVisitor->dx, $this->animationFactoryInitializationVisitor->dy, $this->animationBehaviorFactory->getOrCreateInstance_0());
        } else {
            return (new \org\allbinary\animation\image\ImageBaseRotationAnimation())->jinit_ImageBaseRotationAnimation_4($this->getImage_0(), \org\allbinary\math\AngleInfo::getInstance_1($this->angleIncrement), \org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, $this->animationBehaviorFactory->getOrCreateInstance_0());
        }
    }
    public function getAngleIncrementP_0(): int {
        return $this->angleIncrement;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageRotationAnimationFactory(): void {
    \org\allbinary\animation\image\ImageRotationAnimationFactory::jclinit();
}

