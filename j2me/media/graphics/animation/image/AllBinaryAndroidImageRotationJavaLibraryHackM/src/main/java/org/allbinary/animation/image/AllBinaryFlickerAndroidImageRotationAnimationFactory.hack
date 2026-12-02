// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AllBinaryFlickerAndroidImageRotationAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $image = null;
    public int $angleIncrement = 0;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_AllBinaryFlickerAndroidImageRotationAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryFlickerAndroidImageRotationAnimationFactory) {
            return;
        }
        self::$jci_AllBinaryFlickerAndroidImageRotationAnimationFactory = true;
    }

    public function initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory(): this {
        $this->image = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        return $this;
    }
    public function jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5(dynamic $image, int $width, int $height, int $angleIncrement, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory();
        $this->setImage_1($image);
        $this->angleIncrement = $angleIncrement;
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $image = \org\allbinary\media\image\ImageCopyUtil::getInstance_0()->createImage_1($this->getImage_0());
        return (new \org\allbinary\animation\image\AllBinaryFlickerAndroidImageRotationAnimation())->jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($this->getImage_0(), $image, \org\allbinary\math\AngleInfo::getInstance_1($this->angleIncrement), \org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
    public function getAngleIncrement_0(): int {
        return $this->angleIncrement;
    }
    public function setImage_1(dynamic $image): void {
        $this->image = $image;
    }
    public function getImage_0(): dynamic {
        return $this->image;
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryFlickerAndroidImageRotationAnimationFactory(): void {
    \org\allbinary\animation\image\AllBinaryFlickerAndroidImageRotationAnimationFactory::jclinit();
}

