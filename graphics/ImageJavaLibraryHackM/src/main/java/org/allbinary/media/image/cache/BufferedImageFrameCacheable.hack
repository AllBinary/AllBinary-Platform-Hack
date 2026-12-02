// Generated Code Do Not Modify
namespace org\allbinary\media\image\cache;

class BufferedImageFrameCacheable extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterface {
    public dynamic $frame = null;
    public dynamic $bufferedImage = null;
    public static bool $jci_BufferedImageFrameCacheable = false;

    public static function jclinit(): void {
        if (self::$jci_BufferedImageFrameCacheable) {
            return;
        }
        self::$jci_BufferedImageFrameCacheable = true;
    }

    public function initFields_BufferedImageFrameCacheable(): this {
        return $this;
    }
    public function jinit_BufferedImageFrameCacheable_2(dynamic $bufferedImage, dynamic $frame): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedImageFrameCacheable();
        $this->frame = $frame;
        $this->setBufferedImage_1($bufferedImage);
        return $this;
    }
    public function getKey_0(): dynamic {
        return $this->frame;
    }
    public function getBufferedImage_0(): dynamic {
        return $this->bufferedImage;
    }
    public function setBufferedImage_1(dynamic $bufferedImage): void {
        $this->bufferedImage = $bufferedImage;
    }
    public function getFrame_0(): dynamic {
        return $this->frame;
    }
    public function setFrame_1(dynamic $frame): void {
        $this->frame = $frame;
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
function jclinit_BufferedImageFrameCacheable(): void {
    \org\allbinary\media\image\cache\BufferedImageFrameCacheable::jclinit();
}

