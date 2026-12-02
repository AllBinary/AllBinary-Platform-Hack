// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class LeftToRightImageAnimationFactory extends \org\allbinary\animation\image\BaseImageAnimationFactory {
    public static bool $jci_LeftToRightImageAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LeftToRightImageAnimationFactory) {
            return;
        }
        self::$jci_LeftToRightImageAnimationFactory = true;
    }

    public function initFields_LeftToRightImageAnimationFactory(): this {
        return $this;
    }
    public function jinit_LeftToRightImageAnimationFactory_5(dynamic $image, dynamic $sequenceArray, int $dx, int $dy, dynamic $animationBehaviorFactory): this {
        $this->jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $image->getWidth_0(), $image->getHeight_0(), $dx, $dy, $animationBehaviorFactory);
        $this->initFields_LeftToRightImageAnimationFactory();
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $scaledImage = $this->animationFactoryImageScaleUtil->createImage_5($this->getImage_0(), $this->animationFactoryInitializationVisitor->width, $this->animationFactoryInitializationVisitor->height, $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        if ((($this->animationFactoryInitializationVisitor->dx != 0) || ($this->animationFactoryInitializationVisitor->dy != 0))) {
            $this->animationFactoryImageScaleUtil->processAdjust_1($this);
            return (new \org\allbinary\animation\image\AdjustedLeftToRightImageAnimation())->jinit_AdjustedLeftToRightImageAnimation_5($scaledImage, $this->getSequenceArray_0(), $this->animationFactoryInitializationVisitor->dx, $this->animationFactoryInitializationVisitor->dy, $this->animationBehaviorFactory->getOrCreateInstance_0());
        } else {
            return (new \org\allbinary\animation\image\LeftToRightImageAnimation())->jinit_LeftToRightImageAnimation_3($scaledImage, $this->getSequenceArray_0(), $this->animationBehaviorFactory->getOrCreateInstance_0());
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LeftToRightImageAnimationFactory(): void {
    \org\allbinary\animation\image\LeftToRightImageAnimationFactory::jclinit();
}

