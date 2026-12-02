// Generated Code Do Not Modify
namespace org\allbinary\image;

class ImageCache extends \org\allbinary\image\ImageCacheBase {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $systemWrapper = null;
    public dynamic $tsUtil = null;
    public static bool $jci_ImageCache = false;
    public static dynamic $NULL_IMAGE_CACHE = null;

    public static function jclinit(): void {
        if (self::$jci_ImageCache) {
            return;
        }
        self::$jci_ImageCache = true;
        self::$NULL_IMAGE_CACHE = (new \org\allbinary\image\ImageCache())->jinit_ImageCache_0();
    }

    public function initFields_ImageCache(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->systemWrapper = \org\allbinary\logic\ABSystemWrapper::getInstance_0();
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        return $this;
    }
    public function jinit_ImageCache_0(): this {
        $this->jinit_ImageCacheBase_0();
        $this->initFields_ImageCache();
        return $this;
    }
    public function get_3(dynamic $caller, int $width, int $height): dynamic {
        $foundIndex = $this->getIndexWH_2($width, $height);
        $image = $this->getFromAvailable_3($foundIndex, $width, $height);
        if ((\JR::same($image, \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
            $this->volume = \JR::arith('PLUS', $this->volume, \JR::i32($width * $height));
            if (($this->volume > 32000)) {
                $this->tsUtil->gc_0();
                $this->volume = 0;
            }
            $image = $this->createImage_3($caller, $width, $height);
            if (($foundIndex == -1)) {
                $foundIndex = $this->nextIndex;
                $this->widths->a[$this->nextIndex] = $width;
                $this->heights->a[$this->nextIndex] = $height;
                $this->nextIndex = ($this->nextIndex + 1);
            }
            $this->listOfList->a[$foundIndex]->add_1($image);
        }
        return $image;
    }
    public function get_1(dynamic $key): dynamic {
        $resourceUtil = \org\allbinary\data\resource\ResourceUtil::getInstance_0();
        $resourceId = $resourceUtil->getResourceId_1($key);
        $image = $this->getImage_1($resourceId);
        if ((\JR::same($image, \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
            $inputStream = \JR::nul();
            try {
                $this->logUtil->putF_3(\org\allbinary\system\Memory::getInfo_0(), $this, $this->commonStrings->GET);
                $image = $this->createImage_2($key, $inputStream);
            } catch (\Throwable $jxN76739) {
                $jcN76739 = \JR::caught($jxN76739);
                if (($jcN76739 is \java\lang\Exception)) {
                    $e = $jcN76739;
                $this->logUtil->put_4('Exception: Trying Again After GC', $this, $this->commonStrings->GET, $e);
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('InputStream: ')->append_1($inputStream->toString_0())->toString_0(), $this, $this->commonStrings->GET);
                $this->tsUtil->gc_0();
                $this->tsUtil->gc_0();
                $this->logUtil->putF_3(\org\allbinary\system\Memory::getInfo_0(), $this, $this->commonStrings->GET);
                \java\lang\Thread::sleep_1(100);
                $image = $this->createImage_2($key, $inputStream);
                } else {
                    throw $jxN76739;
                }
            }
            $this->hashtable->put_2($resourceId, $image);
        }
        return $image;
    }
    public function getIndex_1(dynamic $key): int {
        $gdResources = \org\allbinary\game\gd\resource\GDResources::getInstance_0();
        $resourceStringArray = $gdResources->resourceStringArray;
        $size = \JR::alen($resourceStringArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (($resourceStringArray->a[$index] === $key)) {
                return $index;
            }
        }
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('unable to find key: ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($key))->toString_0(), $this, $this->commonStrings->RUN);
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function createImage_2(dynamic $key, dynamic $inputStream): dynamic {
        return \javax\microedition\lcdui\Image::createImageLater_3($key, -1, -1);
    }
    public function isLazy_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCache(): void {
    \org\allbinary\image\ImageCache::jclinit();
}

