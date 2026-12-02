// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\pixel;

class PixelDeltaFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_PixelDeltaFactory = false;
    public static dynamic $cacheInterface = null;

    public static function jclinit(): void {
        if (self::$jci_PixelDeltaFactory) {
            return;
        }
        self::$jci_PixelDeltaFactory = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        $instance = 'PixelDeltaFactory';
        try {
            $logUtil->putF_3($commonStrings->START, $instance, $STATIC_BLOCK);
            self::$cacheInterface = \org\allbinary\logic\util\cache\CacheInterfaceFactory::getInstance_2(\org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->CACHE, \org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->THIRTY_MINUTES_TEN_THOUSAND_MAX);
            $logUtil->putF_3($commonStrings->END, $instance, $STATIC_BLOCK);
        } catch (\Throwable $jxN68485) {
            $jcN68485 = \JR::caught($jxN68485);
            if (($jcN68485 is \java\lang\Exception)) {
                $e = $jcN68485;
            $logUtil->put_4($commonStrings->EXCEPTION, $instance, $STATIC_BLOCK, $e);
            } else {
                throw $jxN68485;
            }
        }
    }

    public function initFields_PixelDeltaFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    
    public function jinit_PixelDeltaFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PixelDeltaFactory();
        return $this;
    }
    public static function getInstance_4(int $x, int $y, int $rgb1, int $rgb2): dynamic {
        $point = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($x, $y);
        $colorDelta = \org\allbinary\media\image\comparison\color\ColorDeltaFactory::getInstance_2($rgb1, $rgb2);
        $pixelDelta = self::$cacheInterface->get_1(\org\allbinary\media\image\comparison\pixel\PixelDelta::getKey_2($point, $colorDelta));
        if (($pixelDelta === null)) {
            $pixelDelta = (new \org\allbinary\media\image\comparison\pixel\PixelDelta())->jinit_PixelDelta_2($point, $colorDelta);
        }
        return $pixelDelta;
    }
}

<<__DynamicallyCallable>>
function jclinit_PixelDeltaFactory(): void {
    \org\allbinary\media\image\comparison\pixel\PixelDeltaFactory::jclinit();
}

