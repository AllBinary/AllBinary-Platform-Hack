// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageArrayRotationUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $TOTAL_ANGLE = null;
    public static bool $jci_ImageArrayRotationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayRotationUtil) {
            return;
        }
        self::$jci_ImageArrayRotationUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageArrayRotationUtil())->jinit_ImageArrayRotationUtil_0();
    }

    public function initFields_ImageArrayRotationUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->TOTAL_ANGLE = 'totalAngle: ';
        return $this;
    }

    public function jinit_ImageArrayRotationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageArrayRotationUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_3(dynamic $imageProcessorInput, dynamic $input, dynamic $visitor): void {
        $totalAngle = \JR::nul();
        if ((\JR::same($input, $this->commonStrings->UP))) {
            $totalAngle = \java\lang\Integer::valueOf_1(-90);
        } else if ((\JR::same($input, $this->commonStrings->DOWN))) {
            $totalAngle = \java\lang\Integer::valueOf_1(90);
        } else {
            $totalAngle = \java\lang\Integer::valueOf_1($input);
        }
        $generatedBufferedImage = \JR::nul();
        $bufferedImageArray = $imageProcessorInput->getBufferedImageArray_0();
        $index = 0;
        for (; ($index < \JR::alen($bufferedImageArray)); $index = \JR::i32($index + 1)) {
            $this->logUtil->putF_3((\JR::s($this->TOTAL_ANGLE) . \JR::str($totalAngle)), $this, $this->commonStrings->RUN);
            $generatedBufferedImage = \org\allbinary\media\image\ImageJ2SERotationUtil::getInstance_0()->getRotatedImage_2($bufferedImageArray->a[$index], \JN::intValue_0($totalAngle));
            $visitor->visit_3($generatedBufferedImage, $input, $index);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayRotationUtil(): void {
    \org\allbinary\media\image\ImageArrayRotationUtil::jclinit();
}

