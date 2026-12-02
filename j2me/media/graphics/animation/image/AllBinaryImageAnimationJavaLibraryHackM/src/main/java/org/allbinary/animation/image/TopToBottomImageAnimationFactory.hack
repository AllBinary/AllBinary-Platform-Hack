// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class TopToBottomImageAnimationFactory extends \org\allbinary\animation\image\BaseImageAnimationFactory {
    public static bool $jci_TopToBottomImageAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TopToBottomImageAnimationFactory) {
            return;
        }
        self::$jci_TopToBottomImageAnimationFactory = true;
    }

    public function initFields_TopToBottomImageAnimationFactory(): this {
        return $this;
    }
    public function jinit_TopToBottomImageAnimationFactory_3(dynamic $image, dynamic $sequenceArray, dynamic $animationBehaviorFactory): this {
        $this->jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $image->getWidth_0(), $image->getHeight_0(), 0, 0, $animationBehaviorFactory);
        $this->initFields_TopToBottomImageAnimationFactory();
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $scaledImage = $this->animationFactoryImageScaleUtil->createImage_5($this->getImage_0(), $this->animationFactoryInitializationVisitor->width, $this->animationFactoryInitializationVisitor->height, $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        return (new \org\allbinary\animation\image\TopToBottomImageAnimation())->jinit_TopToBottomImageAnimation_3($scaledImage, $this->getSequenceArray_0(), $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TopToBottomImageAnimationFactory(): void {
    \org\allbinary\animation\image\TopToBottomImageAnimationFactory::jclinit();
}

