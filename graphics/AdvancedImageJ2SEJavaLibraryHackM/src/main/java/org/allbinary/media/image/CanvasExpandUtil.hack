// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class CanvasExpandUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public static bool $jci_CanvasExpandUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CanvasExpandUtil) {
            return;
        }
        self::$jci_CanvasExpandUtil = true;
        self::$instance = (new \org\allbinary\media\image\CanvasExpandUtil())->jinit_CanvasExpandUtil_0();
    }

    public function initFields_CanvasExpandUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        return $this;
    }

    public function jinit_CanvasExpandUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CanvasExpandUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_4(dynamic $imageProcessorInput, int $increaseX, int $increaseY, dynamic $visitor): void {
        $imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        $bufferedImageArray = $imageProcessorInput->getBufferedImageArray_0();
        $subBufferedImageArray = \JR::newArray(\JR::alen($bufferedImageArray), null);
        $size = \JR::alen($bufferedImageArray);
        $bufferedImage = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $bufferedImage = $bufferedImageArray->a[$index];
            $subBufferedImageArray->a[$index] = $imageUtil->createBufferedImage_4($bufferedImage, \JR::i32($bufferedImage->getWidth_0() + $increaseX), \JR::i32($bufferedImage->getHeight_0() + $increaseY), false);
            $visitor->visit_3($subBufferedImageArray->a[$index], $this->stringUtil->EMPTY_STRING, $index);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CanvasExpandUtil(): void {
    \org\allbinary\media\image\CanvasExpandUtil::jclinit();
}

