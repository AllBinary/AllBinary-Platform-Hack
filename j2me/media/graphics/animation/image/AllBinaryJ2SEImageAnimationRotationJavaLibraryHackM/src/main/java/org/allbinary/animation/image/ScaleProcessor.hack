// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ScaleProcessor extends \org\allbinary\animation\image\ScaleBaseProcessor {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageScaleUtil = null;
    public static bool $jci_ScaleProcessor = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_ScaleProcessor) {
            return;
        }
        self::$jci_ScaleProcessor = true;
        self::$instanceC = (new \org\allbinary\animation\image\ScaleProcessor())->jinit_ScaleProcessor_0();
    }

    public function initFields_ScaleProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->imageScaleUtil = \org\allbinary\media\image\ImageScaleUtil::getInstance_0();
        return $this;
    }

    public function jinit_ScaleProcessor_0(): this {
        $this->jinit_ScaleBaseProcessor_0();
        $this->initFields_ScaleProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function update_8(dynamic $originalImage, dynamic $originalImageArray, dynamic $ximageToShowArray, int $unused, num $scaleX, num $scaleY, num $maxScaleX, num $maxScaleY): void {
        try {
            $this->imageScaleUtil->scale2_8($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY);
        } catch (\Throwable $jxN72487) {
            $jcN72487 = \JR::caught($jxN72487);
            if (($jcN72487 is \java\lang\Exception)) {
                $e = $jcN72487;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->UPDATE, $e);
            } else {
                throw $jxN72487;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ScaleProcessor(): void {
    \org\allbinary\animation\image\ScaleProcessor::jclinit();
}

