// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageJ2SERotationUtil extends \java\lang\Object_ {
    public dynamic $imageUtil = null;
    public dynamic $imageJ2SEUtil = null;
    public num $TWO_PIE = 0.0;
    public static bool $jci_ImageJ2SERotationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageJ2SERotationUtil) {
            return;
        }
        self::$jci_ImageJ2SERotationUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageJ2SERotationUtil())->jinit_ImageJ2SERotationUtil_0();
    }

    public function initFields_ImageJ2SERotationUtil(): this {
        $this->imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        $this->imageJ2SEUtil = \org\allbinary\media\image\ImageJ2SEUtil::getInstance_0();
        $this->TWO_PIE = (2.0 * \java\lang\Math::$PI);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageJ2SERotationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageJ2SERotationUtil();
        return $this;
    }
    public function getRotatedImage_2(dynamic $bufferedImage, int $totalAngle): dynamic {
        return $this->getRotatedImageRadians_2($bufferedImage, \JR::ddiv(($this->TWO_PIE * ((float) ($totalAngle))), 360.0));
    }
    public function getRotatedImageRadians_2(dynamic $bufferedImage, num $radians): dynamic {
        $newBufferedImage = $this->imageUtil->create_2($bufferedImage->getWidth_1(null), $bufferedImage->getHeight_1(null));
        return $this->drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $newBufferedImage->createGraphics_0(), $radians);
    }
    public function drawRotatedImageRadians_4(dynamic $bufferedImage, dynamic $newBufferedImage, dynamic $g, num $radians): dynamic {
        $g->rotate_3($radians, \JR::div($newBufferedImage->getWidth_1(null), 2), \JR::div($newBufferedImage->getHeight_1(null), 2));
        $g->drawImage_6($bufferedImage, 0, 0, $bufferedImage->getWidth_1(null), $bufferedImage->getHeight_1(null), null);
        $g->dispose_0();
        return $newBufferedImage;
    }
    public function rotateImage_3(dynamic $bufferedImage, dynamic $newBufferedImage, int $totalAngle): dynamic {
        $g = $newBufferedImage->createGraphics_0();
        $g->setBackground_1($this->imageJ2SEUtil->TRANSPARENT_COLOR);
        $g->clearRect_4(0, 0, $newBufferedImage->getWidth_0(), $newBufferedImage->getHeight_0());
        return $this->drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, \JR::ddiv(($this->TWO_PIE * ((float) ($totalAngle))), 360.0));
    }
    public function createRotatedImage_3(dynamic $bufferedImage, dynamic $newBufferedImage, int $totalAngle): dynamic {
        $g = $newBufferedImage->createGraphics_0();
        return $this->drawRotatedImageRadians_4($bufferedImage, $newBufferedImage, $g, \JR::ddiv(($this->TWO_PIE * ((float) ($totalAngle))), 360.0));
    }
    public function getRotatedImages_3(dynamic $bufferedImage, int $numberOfFrames, int $totalAngle): dynamic {
        $bufferedImageArray = \JR::newArray($numberOfFrames, null);
        $arc = \JR::ddiv((($this->TWO_PIE) * ((float) ($totalAngle))), 360.0);
        $size = \JR::alen($bufferedImageArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $radians = ((\JR::ddiv($arc, ((float) ($size)))) * ((float) ($index)));
            $bufferedImageArray->a[$index] = $this->getRotatedImageRadians_2($bufferedImage, $radians);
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
        $bufferedImage = $this->imageUtil->create_2(\JR::arith('MULTIPLY', $firstBufferedImage->getWidth_1(null), $columns), \JR::arith('MULTIPLY', $firstBufferedImage->getHeight_1(null), $rows));
        $g = $bufferedImage->createGraphics_0();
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
            $g->drawImage_6($nextBufferedImage, \JR::arith('MULTIPLY', $nextBufferedImage->getWidth_1(null), $columnIndex), \JR::arith('MULTIPLY', $nextBufferedImage->getHeight_1(null), $rowIndex), $nextBufferedImage->getWidth_1(null), $nextBufferedImage->getHeight_1(null), null);
            $columnIndex = \JR::i32($columnIndex + 1);
        }
        $g->dispose_0();
        return $bufferedImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageJ2SERotationUtil(): void {
    \org\allbinary\media\image\ImageJ2SERotationUtil::jclinit();
}

