// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\color;

class ColorDeltaFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ColorDeltaFactory = false;
    public static dynamic $cacheInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ColorDeltaFactory) {
            return;
        }
        self::$jci_ColorDeltaFactory = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        $instance = 'ColorDeltaFactory';
        try {
            $logUtil->putF_3($commonStrings->START, $instance, $STATIC_BLOCK);
            self::$cacheInterface = \org\allbinary\logic\util\cache\CacheInterfaceFactory::getInstance_2(\org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->CACHE, \org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->THIRTY_MINUTES_TEN_THOUSAND_MAX);
            $logUtil->putF_3($commonStrings->END, $instance, $STATIC_BLOCK);
        } catch (\Throwable $jxN68070) {
            $jcN68070 = \JR::caught($jxN68070);
            if (($jcN68070 is \java\lang\Exception)) {
                $e = $jcN68070;
            $logUtil->put_4($commonStrings->EXCEPTION, $instance, $STATIC_BLOCK, $e);
            } else {
                throw $jxN68070;
            }
        }
    }

    public function initFields_ColorDeltaFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    
    public function jinit_ColorDeltaFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorDeltaFactory();
        return $this;
    }
    public static function getInstance_2(int $rgb1, int $rgb2): dynamic {
        $colorDelta = self::$cacheInterface->get_1(\org\allbinary\media\image\comparison\color\ColorDelta::getKey_2($rgb1, $rgb2));
        if (($colorDelta === null)) {
            $colorDelta = (new \org\allbinary\media\image\comparison\color\ColorDelta())->jinit_ColorDelta_2($rgb1, $rgb2);
        }
        return $colorDelta;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorDeltaFactory(): void {
    \org\allbinary\media\image\comparison\color\ColorDeltaFactory::jclinit();
}

