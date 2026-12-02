// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class CanvasTrimUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public static bool $jci_CanvasTrimUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CanvasTrimUtil) {
            return;
        }
        self::$jci_CanvasTrimUtil = true;
        self::$instance = (new \org\allbinary\media\image\CanvasTrimUtil())->jinit_CanvasTrimUtil_0();
    }

    public function initFields_CanvasTrimUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        return $this;
    }

    public function jinit_CanvasTrimUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CanvasTrimUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_6(dynamic $imageProcessorInput, int $cutCanvasFromLeftReduction, int $cutCanvasFromTopReduction, int $cutCanvasFromRightReduction, int $cutCanvasFromBottomReduction, dynamic $visitor): void {
        $bufferedImageArray = $imageProcessorInput->getBufferedImageArray_0();
        $subBufferedImageArray = \JR::newArray(\JR::alen($bufferedImageArray), null);
        $size = \JR::alen($bufferedImageArray);
        $bufferedImage = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $bufferedImage = $bufferedImageArray->a[$index];
            $subBufferedImageArray->a[$index] = $bufferedImage->getSubimage_4($cutCanvasFromLeftReduction, $cutCanvasFromTopReduction, \JR::arith('MINUS', \JR::arith('MINUS', $bufferedImage->getWidth_0(), $cutCanvasFromLeftReduction), $cutCanvasFromRightReduction), \JR::arith('MINUS', \JR::arith('MINUS', $bufferedImage->getHeight_0(), $cutCanvasFromTopReduction), $cutCanvasFromBottomReduction));
            $visitor->visit_3($subBufferedImageArray->a[$index], $this->stringUtil->EMPTY_STRING, $index);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CanvasTrimUtil(): void {
    \org\allbinary\media\image\CanvasTrimUtil::jclinit();
}

