// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class BufferedImageUtil2 extends \java\lang\Object_ {
    public dynamic $imageUtil = null;
    public static bool $jci_BufferedImageUtil2 = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BufferedImageUtil2) {
            return;
        }
        self::$jci_BufferedImageUtil2 = true;
        self::$instance = (new \org\allbinary\media\image\BufferedImageUtil2())->jinit_BufferedImageUtil2_0();
    }

    public function initFields_BufferedImageUtil2(): this {
        $this->imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        return $this;
    }

    public function jinit_BufferedImageUtil2_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedImageUtil2();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function createSpriteImage_1(dynamic $bufferedImageArray): dynamic {
        $columns = \JR::alen($bufferedImageArray);
        $max = $columns;
        $rows = 0;
        if ((\JR::alen($bufferedImageArray) < $columns)) {
            $columns = \JR::alen($bufferedImageArray);
        }
        $rows = (\JR::idiv(\JR::alen($bufferedImageArray), $columns));
        if ((\JR::irem(\JR::alen($bufferedImageArray), $columns) != 0)) {
            $rows = \JR::i32($rows + 1);
        }
        $bufferedImage = $this->imageUtil->create_2(\JR::arith('MULTIPLY', $bufferedImageArray->a[0]->getWidth_1(null), $columns), \JR::arith('MULTIPLY', $bufferedImageArray->a[0]->getHeight_1(null), $rows));
        $g = $bufferedImage->createGraphics_0();
        $columnIndex = 0;
        $rowIndex = 0;
        $index = 0;
        for (; ($index < \JR::alen($bufferedImageArray)); $index = \JR::i32($index + 1)) {
            if (((\JR::idiv($index, $max) != 0) && (\JR::irem($index, $max) == 0))) {
                $rowIndex = \JR::i32($rowIndex + 1);
                $columnIndex = 0;
            }
            $g->drawImage_6($bufferedImageArray->a[$index], \JR::arith('MULTIPLY', $bufferedImageArray->a[$index]->getWidth_1(null), $columnIndex), \JR::arith('MULTIPLY', $bufferedImageArray->a[$index]->getHeight_1(null), $rowIndex), $bufferedImageArray->a[$index]->getWidth_1(null), $bufferedImageArray->a[$index]->getHeight_1(null), null);
            $columnIndex = \JR::i32($columnIndex + 1);
        }
        $g->dispose_0();
        return $bufferedImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedImageUtil2(): void {
    \org\allbinary\media\image\BufferedImageUtil2::jclinit();
}

