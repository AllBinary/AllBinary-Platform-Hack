// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class ImageCaptionIndexedAnimationFactory extends \java\lang\Object_ implements \org\allbinary\animation\AnimationInterfaceFactoryInterface {
    public dynamic $animationFactoryImageScaleUtil = null;
    public dynamic $animationFactorySpriteScaleUtil = null;
    public dynamic $captionImage = null;
    public dynamic $spriteMovieImage = null;
    public int $frameWidth = 0;
    public int $frameHeight = 0;
    public int $captionDx = 0;
    public int $captionDy = 0;
    public int $dx = 0;
    public int $dy = 0;
    public int $time = 0;
    public dynamic $soundInterface = null;
    public dynamic $scaleProperties = null;
    public dynamic $animationBehaviorFactory = null;
    public static bool $jci_ImageCaptionIndexedAnimationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ImageCaptionIndexedAnimationFactory) {
            return;
        }
        self::$jci_ImageCaptionIndexedAnimationFactory = true;
    }

    public function initFields_ImageCaptionIndexedAnimationFactory(): this {
        $this->animationFactoryImageScaleUtil = \org\allbinary\image\AnimationFactoryImageScaleUtil::getInstance_0();
        $this->animationFactorySpriteScaleUtil = \org\allbinary\image\sprite\AnimationFactorySpriteScaleUtil::getInstance_0();
        $this->scaleProperties = \org\allbinary\media\ScaleProperties::$instance;
        return $this;
    }
    public function jinit_ImageCaptionIndexedAnimationFactory_11(dynamic $captionImage, dynamic $spriteMovieImage, dynamic $soundInterface, int $frameWidth, int $frameHeight, int $captionDx, int $captionDy, int $dx, int $dy, int $time, dynamic $animationBehaviorFactory): this {
        $this->jinit_Object_0();
        $this->initFields_ImageCaptionIndexedAnimationFactory();
        if ((\JR::same($animationBehaviorFactory, \org\allbinary\animation\AnimationBehaviorFactory::getInstance_0()))) {
            \org\allbinary\logic\communication\log\ForcedLogUtil::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this);
        }
        $this->captionImage = $captionImage;
        $this->spriteMovieImage = $spriteMovieImage;
        $this->frameWidth = $frameWidth;
        $this->frameHeight = $frameHeight;
        $this->captionDx = $captionDx;
        $this->captionDy = $captionDy;
        $this->dx = $dx;
        $this->dy = $dy;
        $this->time = $time;
        $this->soundInterface = $soundInterface;
        $this->animationBehaviorFactory = $animationBehaviorFactory;
        return $this;
    }
    public function getInstance_1(int $instanceId): dynamic {
        $scaledImage = $this->animationFactoryImageScaleUtil->createImage_5($this->captionImage, $this->captionImage->getWidth_0(), $this->captionImage->getHeight_0(), $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        $animationInterface = (new \org\allbinary\animation\image\ImageAnimation())->jinit_ImageAnimation_2($scaledImage, $this->animationBehaviorFactory->getOrCreateInstance_0());
        $sprite = $this->animationFactorySpriteScaleUtil->createImage_5($this->spriteMovieImage, $this->frameWidth, $this->frameHeight, $this->scaleProperties->scaleWidth, $this->scaleProperties->scaleHeight);
        $movieIndexedAnimationInterface = (new \org\allbinary\animation\image\sprite\SpriteIndexedAnimation())->jinit_SpriteIndexedAnimation_4($sprite, $this->spriteMovieImage, \org\allbinary\graphics\color\BasicColorUtil::getInstance_0()->ZERO_ARRAY, $this->animationBehaviorFactory->getOrCreateInstance_0());
        $player = $this->soundInterface->getPlayerP_0();
        if (($player === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Sound Was not Initialized'));
        }
        return (new \org\allbinary\animation\caption\CaptionIndexedAnimation())->jinit_CaptionIndexedAnimation_9($animationInterface, $movieIndexedAnimationInterface, $player, $this->captionDx, $this->captionDy, $this->dx, $this->dy, $this->time, $this->animationBehaviorFactory->getOrCreateInstance_0());
    }
    public function setInitialScale_1(dynamic $scaleProperties): void {
        $this->scaleProperties = $scaleProperties;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCaptionIndexedAnimationFactory(): void {
    \org\allbinary\animation\image\sprite\ImageCaptionIndexedAnimationFactory::jclinit();
}

