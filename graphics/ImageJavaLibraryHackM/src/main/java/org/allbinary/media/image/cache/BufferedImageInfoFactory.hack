// Generated Code Do Not Modify
namespace org\allbinary\media\image\cache;

class BufferedImageInfoFactory extends \java\lang\Object_ {
    public static bool $jci_BufferedImageInfoFactory = false;
    public static dynamic $hashMap = null;

    public static function jclinit(): void {
        if (self::$jci_BufferedImageInfoFactory) {
            return;
        }
        self::$jci_BufferedImageInfoFactory = true;
        self::$hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
    }

    public function initFields_BufferedImageInfoFactory(): this {
        return $this;
    }
    public function jinit_BufferedImageInfoFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedImageInfoFactory();
        return $this;
    }
    public static function getInstance_3(int $width, int $height, int $type): dynamic {
        $stringbuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringbuffer->appendint_1($width);
        $stringbuffer->appendint_1($height);
        $stringbuffer->appendint_1($type);
        $key = $stringbuffer->toString_0();
        $bufferedImageInfo = self::$hashMap->get_1($key);
        if (($bufferedImageInfo === null)) {
            $bufferedImageInfo = (new \org\allbinary\media\image\cache\BufferedImageInfo())->jinit_BufferedImageInfo_3($width, $height, $type);
            self::$hashMap->put_2($key, $bufferedImageInfo);
        }
        return $bufferedImageInfo;
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedImageInfoFactory(): void {
    \org\allbinary\media\image\cache\BufferedImageInfoFactory::jclinit();
}

