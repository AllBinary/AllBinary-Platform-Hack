// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageScaleUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageCopyUtil = null;
    public dynamic $gameFeatureFactory = null;
    public dynamic $features = null;
    public dynamic $NO_COPY = null;
    public static bool $jci_ImageScaleUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageScaleUtil) {
            return;
        }
        self::$jci_ImageScaleUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageScaleUtil())->jinit_ImageScaleUtil_0();
    }

    public function initFields_ImageScaleUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->imageCopyUtil = \org\allbinary\media\image\ImageCopyUtil::getInstance_0();
        $this->gameFeatureFactory = \org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0();
        $this->features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $this->NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageScaleUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageScaleUtil();
        return $this;
    }
    public function createImage2_7(dynamic $imageCache, dynamic $originalImage, num $scaleNominatorX, num $scaleDenominatorX, num $scaleNominatorY, num $scaleDenominatorY, bool $cached): dynamic {
        return $this->createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, true);
    }
    public function createImage3_8(dynamic $imageCache, dynamic $originalImage, num $scaleNominatorX, num $scaleDenominatorX, num $scaleNominatorY, num $scaleDenominatorY, bool $cached, bool $mutable): dynamic {
        if ((!$this->features->isFeature_1($this->gameFeatureFactory->POST_IMAGE_LOADING_MODIFICATION))) {
            $this->logUtil->putF_3($this->NO_COPY, $this, $this->commonStrings->CONSTRUCTOR);
            return $originalImage;
        }
        $width = $originalImage->getWidth_0();
        $height = $originalImage->getHeight_0();
        $scaleX = \JR::f32(\JR::ddiv($scaleNominatorX, $scaleDenominatorX));
        $scaleY = \JR::f32(\JR::ddiv($scaleNominatorY, $scaleDenominatorY));
        $scaledImage = $this->imageCopyUtil->createImageWH_4($originalImage, \JR::d2i((\JR::f32($scaleX * \JR::f32($width)))), \JR::d2i((\JR::f32($scaleY * \JR::f32($height)))), $mutable);
        return $scaledImage;
    }
    public function scale2_8(dynamic $originalImage, dynamic $originalImageArray, dynamic $ximageToShowArray, int $unused, num $scaleX, num $scaleY, num $maxScaleX, num $maxScaleY): void {
        $this->scale_9($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY, true);
    }
    public function scale_9(dynamic $originalImage, dynamic $originalImageArray, dynamic $ximageToShowArray, int $unused, num $scaleX, num $scaleY, num $maxScaleX, num $maxScaleY, bool $mutable): void {
        $width = $originalImage->getWidth_0();
        $height = $originalImage->getHeight_0();
        $scaledImage = $this->imageCopyUtil->createImageWH_4($originalImage, \JR::d2i((\JR::f32($scaleX * \JR::f32($width)))), \JR::d2i((\JR::f32($scaleY * \JR::f32($height)))), $mutable);
        $originalImageArray->a[0] = $scaledImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageScaleUtil(): void {
    \org\allbinary\media\image\ImageScaleUtil::jclinit();
}

