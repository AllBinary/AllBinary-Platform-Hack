// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageSwtRotationUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageUtil = null;
    public dynamic $gameFeatureFactory = null;
    public dynamic $features = null;
    public dynamic $NO_COPY = null;
    public static bool $jci_ImageSwtRotationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageSwtRotationUtil) {
            return;
        }
        self::$jci_ImageSwtRotationUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageSwtRotationUtil())->jinit_ImageSwtRotationUtil_0();
    }

    public function initFields_ImageSwtRotationUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        $this->gameFeatureFactory = \org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0();
        $this->features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $this->NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageSwtRotationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageSwtRotationUtil();
        return $this;
    }
    public function getRotatedImage_2(dynamic $bufferedImage, int $totalAngle): dynamic {
        if ((!$this->features->isFeature_1($this->gameFeatureFactory->POST_IMAGE_LOADING_MODIFICATION))) {
            $this->logUtil->putF_3($this->NO_COPY, $this, $this->commonStrings->CONSTRUCTOR);
            return $bufferedImage;
        }
        return $bufferedImage;
    }
    public function getRotatedImage2_4(dynamic $bufferedImage, dynamic $newBufferedImage, dynamic $gc, num $angle): dynamic {
        if ((!$this->features->isFeature_1($this->gameFeatureFactory->POST_IMAGE_LOADING_MODIFICATION))) {
            $this->logUtil->putF_3($this->NO_COPY, $this, $this->commonStrings->CONSTRUCTOR);
            return $bufferedImage;
        }
        return $bufferedImage;
    }
    public function rotateImage_4(dynamic $originalSwtImage, dynamic $newSwtImage, dynamic $gc, int $totalAngle): dynamic {
        return $this->getRotatedImage2_4($originalSwtImage, $newSwtImage, $gc, $totalAngle);
    }
    public function getRotatedImageSWT_4(dynamic $bufferedImage, dynamic $newSwtImage, dynamic $gc, int $totalAngle): dynamic {
        return $this->getRotatedImage2_4($bufferedImage, $newSwtImage, $gc, $totalAngle);
    }
    public function getRotatedImages_3(dynamic $bufferedImage, int $numberOfFrames, int $totalAngle): dynamic {
        $bufferedImageArray = \JR::newArray($numberOfFrames, null);
        $angle = 0;
        $size = \JR::alen($bufferedImageArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $angle = \JR::i32((\JR::idiv($totalAngle, $size)) * $index);
            $bufferedImageArray->a[$index] = $this->getRotatedImage_2($bufferedImage, $angle);
        }
        return $bufferedImageArray;
    }
    public function createSpriteImage_1(dynamic $bufferedImageArray): dynamic {
        $columns = 9;
        $rows = 0;
        $size = \JR::alen($bufferedImageArray);
        if (($size < $columns)) {
            $columns = $size;
        }
        $rows = (\JR::idiv($size, $columns));
        if ((\JR::irem($size, $columns) != 0)) {
            $rows = \JR::i32($rows + 1);
        }
        $firstBufferedImage = $bufferedImageArray->a[0];
        $imageData = $firstBufferedImage->getImageData_0();
        $bufferedImage = $this->imageUtil->create_2(\JR::i32($imageData->width * $columns), \JR::i32($imageData->height * $rows));
        $gc = (new \org\eclipse\swt\graphics\GC())->jinit_GC_1($bufferedImage);
        $gc->setAntialias_1(\org\eclipse\swt\SWT::$ON);
        $gc->setInterpolation_1(\org\eclipse\swt\SWT::$HIGH);
        $columnIndex = 0;
        $rowIndex = 0;
        $nextBufferedImage = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (((\JR::idiv($index, 9) != 0) && (\JR::irem($index, 9) == 0))) {
                $rowIndex = \JR::i32($rowIndex + 1);
                $columnIndex = 0;
            }
            $nextBufferedImage = $bufferedImageArray->a[$index];
            $imageData = $nextBufferedImage->getImageData_0();
            $gc->drawImage_9($bufferedImage, 0, 0, $bufferedImage->getBounds_0()->width, $bufferedImage->getBounds_0()->height, \JR::i32($imageData->width * $columnIndex), \JR::i32($imageData->height * $rowIndex), $imageData->width, $imageData->height);
            $columnIndex = \JR::i32($columnIndex + 1);
        }
        $gc->dispose_0();
        return $bufferedImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageSwtRotationUtil(): void {
    \org\allbinary\media\image\ImageSwtRotationUtil::jclinit();
}

