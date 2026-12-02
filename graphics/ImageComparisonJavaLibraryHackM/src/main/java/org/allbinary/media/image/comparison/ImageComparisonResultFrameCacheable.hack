// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison;

class ImageComparisonResultFrameCacheable extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterface {
    public dynamic $frame = null;
    public dynamic $imageComparisonResult = null;
    public static bool $jci_ImageComparisonResultFrameCacheable = false;

    public static function jclinit(): void {
        if (self::$jci_ImageComparisonResultFrameCacheable) {
            return;
        }
        self::$jci_ImageComparisonResultFrameCacheable = true;
    }

    public function initFields_ImageComparisonResultFrameCacheable(): this {
        return $this;
    }
    public function jinit_ImageComparisonResultFrameCacheable_2(dynamic $imageComparisonResult, dynamic $frame): this {
        $this->jinit_Object_0();
        $this->initFields_ImageComparisonResultFrameCacheable();
        $this->setImageComparisonResult_1($imageComparisonResult);
        $this->frame = $frame;
        return $this;
    }
    public function getKey_0(): dynamic {
        return $this->frame;
    }
    public function getFrame_0(): dynamic {
        return $this->frame;
    }
    public function setFrame_1(dynamic $frame): void {
        $this->frame = $frame;
    }
    public function getImageComparisonResult_0(): dynamic {
        return $this->imageComparisonResult;
    }
    public function setImageComparisonResult_1(dynamic $imageComparisonResult): void {
        $this->imageComparisonResult = $imageComparisonResult;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\JR::getClass($this)->getName_0());
        $stringBuffer->append_1(' Frame: ');
        $stringBuffer->appendlong_1($this->getFrame_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparisonResultFrameCacheable(): void {
    \org\allbinary\media\image\comparison\ImageComparisonResultFrameCacheable::jclinit();
}

