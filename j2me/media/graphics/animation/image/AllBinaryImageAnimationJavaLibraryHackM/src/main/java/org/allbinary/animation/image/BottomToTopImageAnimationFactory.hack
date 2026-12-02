// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class BottomToTopImageAnimationFactory extends \org\allbinary\animation\image\BaseImageAnimationFactory {
    public static bool $jci_BottomToTopImageAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BottomToTopImageAnimationFactory) {
            return;
        }
        self::$jci_BottomToTopImageAnimationFactory = true;
    }

    public function initFields_BottomToTopImageAnimationFactory(): this {
        return $this;
    }
    public function jinit_BottomToTopImageAnimationFactory_2(dynamic $image, dynamic $animationBehaviorFactory): this {
        $this->jinit_BaseImageAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), $image->getWidth_0(), $image->getHeight_0(), 0, 0, $animationBehaviorFactory);
        $this->initFields_BottomToTopImageAnimationFactory();
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $scaledImage = $this->animationFactoryImageScaleUtil->createImage_5($this->getImage_0(), $this->animationFactoryInitializationVisitor->width, $this->animationFactoryInitializationVisitor->height, $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        return (new \org\allbinary\animation\image\BottomToTopImageAnimation())->jinit_BottomToTopImageAnimation_2($scaledImage, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_BottomToTopImageAnimationFactory(): void {
    \org\allbinary\animation\image\BottomToTopImageAnimationFactory::jclinit();
}

