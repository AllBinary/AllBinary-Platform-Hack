// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class AllBinarySpriteRotationAnimationFactory extends \org\allbinary\animation\image\BaseImageAnimationFactory implements \org\allbinary\animation\ProceduralAnimationInterfaceFactoryInterface {
    public dynamic $animationFactorySpriteScaleUtil = null;
    public static bool $jci_AllBinarySpriteRotationAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinarySpriteRotationAnimationFactory) {
            return;
        }
        self::$jci_AllBinarySpriteRotationAnimationFactory = true;
    }

    public function initFields_AllBinarySpriteRotationAnimationFactory(): this {
        $this->animationFactorySpriteScaleUtil = \org\allbinary\image\sprite\AnimationFactorySpriteScaleUtil::getInstance_0();
        return $this;
    }
    public static function createWHDY_4(dynamic $image, int $dx, int $dy, dynamic $animationBehaviorFactory): dynamic {
        $spriteRotationAnimationFactory = (new \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory())->jinit_AllBinarySpriteRotationAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), (\JR::shr($image->getHeight_0(), 2)), (\JR::shr($image->getHeight_0(), 2)), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory->initWH_2($dx, $dy);
        return $spriteRotationAnimationFactory;
    }
    public static function createWH_2(dynamic $image, dynamic $animationBehaviorFactory): dynamic {
        return \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory::createWHDY_4($image, 0, 0, $animationBehaviorFactory);
    }
    public static function createDXY_4(dynamic $image, int $dx, int $dy, dynamic $animationBehaviorFactory): dynamic {
        $spriteRotationAnimationFactory = (new \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory())->jinit_AllBinarySpriteRotationAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), $image->getHeight_0(), $image->getHeight_0(), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory->init_2($dx, $dy);
        return $spriteRotationAnimationFactory;
    }
    public static function createDXYQ_4(dynamic $image, int $dx, int $dy, dynamic $animationBehaviorFactory): dynamic {
        $spriteRotationAnimationFactory = (new \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory())->jinit_AllBinarySpriteRotationAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), (\JR::shr($image->getHeight_0(), 2)), (\JR::shr($image->getHeight_0(), 2)), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory->init_2($dx, $dy);
        return $spriteRotationAnimationFactory;
    }
    public static function createQ_2(dynamic $image, dynamic $animationBehaviorFactory): dynamic {
        return (new \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory())->jinit_AllBinarySpriteRotationAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), (\JR::shr($image->getHeight_0(), 2)), (\JR::shr($image->getHeight_0(), 2)), 0, 0, $animationBehaviorFactory);
    }
    public static function createWHF_2(dynamic $image, dynamic $animationBehaviorFactory): dynamic {
        return (new \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory())->jinit_AllBinarySpriteRotationAnimationFactory_7($image, \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0(), $image->getHeight_0(), $image->getHeight_0(), 0, 0, $animationBehaviorFactory);
    }
    public function jinit_AllBinarySpriteRotationAnimationFactory_7(dynamic $image, dynamic $sequenceArray, int $width, int $height, int $dx, int $dy, dynamic $animationBehaviorFactory): this {
        $this->jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
        $this->initFields_AllBinarySpriteRotationAnimationFactory();
        if ((\JR::same($animationBehaviorFactory, \org\allbinary\animation\AnimationBehaviorFactory::getInstance_0()))) {
            \org\allbinary\logic\communication\log\ForcedLogUtil::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this);
        }
        return $this;
    }
    public function init_2(int $dx, int $dy): void {
        $this->animationFactoryInitializationVisitor->dx = $dx;
        $this->animationFactoryInitializationVisitor->dy = $dy;
    }
    public function initWH_2(int $dx, int $dy): void {
        $this->init_2($dx, $dy);
        $this->animationFactoryInitializationVisitor->dx = \JR::i32($this->animationFactoryInitializationVisitor->dx + \JR::idiv(\JR::i32(-$this->animationFactoryInitializationVisitor->width), 5));
        $this->animationFactoryInitializationVisitor->dy = \JR::i32($this->animationFactoryInitializationVisitor->dy + \JR::idiv(\JR::i32(-$this->animationFactoryInitializationVisitor->height), 5));
    }
    public function getInstance_1(int $instanceId): dynamic {
        $sprite = $this->animationFactorySpriteScaleUtil->createImage_5($this->getImage_0(), $this->animationFactoryInitializationVisitor->width, $this->animationFactoryInitializationVisitor->height, $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        if ((($this->animationFactoryInitializationVisitor->dx != 0) || ($this->animationFactoryInitializationVisitor->dy != 0))) {
            return (new \org\allbinary\animation\image\sprite\AllBinaryAdjustedSpriteRotationAnimation())->jinit_AllBinaryAdjustedSpriteRotationAnimation_5($sprite, $this->getImage_0(), $this->animationFactoryInitializationVisitor->dx, $this->animationFactoryInitializationVisitor->dy, $this->animationBehaviorFactory->getOrCreateInstance_0());
        } else {
            return (new \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimation())->jinit_AllBinarySpriteRotationAnimation_3($sprite, $this->getImage_0(), $this->animationBehaviorFactory->getOrCreateInstance_0());
        }
    }
    public function getInstanceAnimation_1(dynamic $animationInterface): dynamic {
        return $this->getInstance_1(0);
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinarySpriteRotationAnimationFactory(): void {
    \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimationFactory::jclinit();
}

