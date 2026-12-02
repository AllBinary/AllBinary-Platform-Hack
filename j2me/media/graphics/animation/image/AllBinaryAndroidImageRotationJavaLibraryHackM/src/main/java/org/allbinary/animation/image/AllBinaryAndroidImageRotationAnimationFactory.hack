// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AllBinaryAndroidImageRotationAnimationFactory extends \org\allbinary\animation\image\BaseImageAnimationFactory {
    public int $angleIncrement = 0;
    public bool $resizeCanvasForRotation = false;
    public static bool $jci_AllBinaryAndroidImageRotationAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryAndroidImageRotationAnimationFactory) {
            return;
        }
        self::$jci_AllBinaryAndroidImageRotationAnimationFactory = true;
    }

    public function initFields_AllBinaryAndroidImageRotationAnimationFactory(): this {
        return $this;
    }
    public static function createFactory_4(dynamic $image, int $width, int $height, dynamic $animationBehaviorFactory): dynamic {
        return (new \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory())->jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, \JR::i16((\JR::idiv(\org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->getGameControlFidelity_0()))), $animationBehaviorFactory, false);
    }
    public static function createFactoryA_5(dynamic $image, int $width, int $height, int $angleIncrement, dynamic $animationBehaviorFactory): dynamic {
        return (new \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory())->jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, false);
    }
    public static function createFactoryU_2(dynamic $image, dynamic $animationBehaviorFactory): dynamic {
        $androidImageRotationAnimationFactory = (new \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory())->jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $image->getWidth_0(), $image->getHeight_0(), \JR::i16((\JR::idiv(\org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->getGameControlFidelity_0()))), $animationBehaviorFactory, false);
        $androidImageRotationAnimationFactory->init_2(\JR::i32(-(\JR::shr($image->getWidth_0(), 2))), \JR::i32(-(\JR::shr($image->getHeight_0(), 2))));
        return $androidImageRotationAnimationFactory;
    }
    public static function createFactoryDXYU_4(dynamic $image, int $dx, int $dy, dynamic $animationBehaviorFactory): dynamic {
        $androidImageRotationAnimationFactory = (new \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory())->jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $image->getWidth_0(), $image->getHeight_0(), \JR::i16((\JR::idiv(\org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->getGameControlFidelity_0()))), $animationBehaviorFactory, false);
        $androidImageRotationAnimationFactory->init_2($dx, $dy);
        return $androidImageRotationAnimationFactory;
    }
    public static function createFactoryADXY_8(dynamic $image, int $width, int $height, int $dx, int $dy, int $angleIncrement, dynamic $animationBehaviorFactory, bool $resizeCanvasForRotation): dynamic {
        $androidImageRotationAnimationFactory = (new \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory())->jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        $androidImageRotationAnimationFactory->init_2($dx, $dy);
        return $androidImageRotationAnimationFactory;
    }
    public function init_2(int $dx, int $dy): void {
        $this->animationFactoryInitializationVisitor->dx = $dx;
        $this->animationFactoryInitializationVisitor->dy = $dy;
        $this->animationFactoryInitializationVisitor->originalDx = $dx;
        $this->animationFactoryInitializationVisitor->originalDy = $dy;
    }
    public function jinit_AllBinaryAndroidImageRotationAnimationFactory_6(dynamic $image, int $width, int $height, int $angleIncrement, dynamic $animationBehaviorFactory, bool $resizeCanvasForRotation): this {
        $this->jinit_BaseImageAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        $this->initFields_AllBinaryAndroidImageRotationAnimationFactory();
        $this->angleIncrement = $angleIncrement;
        $this->resizeCanvasForRotation = $resizeCanvasForRotation;
        return $this;
    }
    public function getCanvasImage_0(): dynamic {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if (($this->resizeCanvasForRotation && (!$features->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)))) {
            return \org\allbinary\media\image\ImageCopyUtil::getInstance_0()->createImageScale_3($this->getImage_0(), \JR::f32(1.44), false);
        } else {
            return $this->getImage_0();
        }
    }
    public function getInstance_1(int $instanceId): dynamic {
        $canvasImage = $this->getCanvasImage_0();
        $scaledImage = $this->animationFactoryImageScaleUtil->createImage_5($canvasImage, $this->animationFactoryInitializationVisitor->width, $this->animationFactoryInitializationVisitor->height, $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        $copyOfScaledImage = \org\allbinary\media\image\ImageCopyUtil::getInstance_0()->createImage_1($scaledImage);
        if ((($this->animationFactoryInitializationVisitor->dx != 0) || ($this->animationFactoryInitializationVisitor->dy != 0))) {
            $this->animationFactoryImageScaleUtil->processAdjust_1($this);
            return (new \org\allbinary\animation\image\AllBinaryAdjustedAndroidImageRotationAnimation())->jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7($scaledImage, $copyOfScaledImage, \org\allbinary\math\AngleInfo::getInstance_1($this->angleIncrement), \org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, $this->animationFactoryInitializationVisitor->dx, $this->animationFactoryInitializationVisitor->dy, $this->animationBehaviorFactory->getOrCreateInstance_0());
        } else {
            return (new \org\allbinary\animation\image\AllBinaryFlickerAndroidImageRotationAnimation())->jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($scaledImage, $copyOfScaledImage, \org\allbinary\math\AngleInfo::getInstance_1($this->angleIncrement), \org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, $this->animationBehaviorFactory->getOrCreateInstance_0());
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryAndroidImageRotationAnimationFactory(): void {
    \org\allbinary\animation\image\AllBinaryAndroidImageRotationAnimationFactory::jclinit();
}

