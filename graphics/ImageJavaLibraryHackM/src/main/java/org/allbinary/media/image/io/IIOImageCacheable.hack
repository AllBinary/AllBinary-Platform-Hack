// Generated Code Do Not Modify
namespace org\allbinary\media\image\io;

class IIOImageCacheable extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterface {
    public dynamic $key = null;
    public dynamic $iioImage = null;
    public static bool $jci_IIOImageCacheable = false;

    public static function jclinit(): void {
        if (self::$jci_IIOImageCacheable) {
            return;
        }
        self::$jci_IIOImageCacheable = true;
    }

    public function initFields_IIOImageCacheable(): this {
        return $this;
    }
    public function jinit_IIOImageCacheable_1(dynamic $key): this {
        $this->jinit_Object_0();
        $this->initFields_IIOImageCacheable();
        $this->key = $key;
        return $this;
    }
    public function getKey_0(): dynamic {
        return $this->key;
    }
    public function setBufferedImage_1(dynamic $bufferedImage): void {
        $this->setIioImage_1((new \javax\imageio\IIOImage())->jinit_IIOImage_3($bufferedImage, null, null));
    }
    public function getIioImage_0(): dynamic {
        return $this->iioImage;
    }
    public function setIioImage_1(dynamic $iioImage): void {
        $this->iioImage = $iioImage;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\JR::getClass($this)->getName_0());
        $stringBuffer->append_1(' Reusable IIOImage');
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_IIOImageCacheable(): void {
    \org\allbinary\media\image\io\IIOImageCacheable::jclinit();
}

