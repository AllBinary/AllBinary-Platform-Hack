// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class ColorCacheFactory extends \java\lang\Object_ {
    public static bool $jci_ColorCacheFactory = false;
    public static dynamic $cacheInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ColorCacheFactory) {
            return;
        }
        self::$jci_ColorCacheFactory = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        try {
            $logUtil->putF_3($commonStrings->START, \JR::classOf('\org\allbinary\graphics\color\ColorCacheFactory'), $STATIC_BLOCK);
            self::$cacheInterface = \org\allbinary\logic\util\cache\AutomaticCacheInterfaceFactory::getInstance_3((new \org\allbinary\graphics\color\ColorCacheableFactory())->jinit_ColorCacheableFactory_0(), \org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->CACHE, \org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->THIRTY_MINUTES_TEN_THOUSAND_MAX);
            $logUtil->putF_3($commonStrings->END, \JR::classOf('\org\allbinary\graphics\color\ColorCacheFactory'), $STATIC_BLOCK);
        } catch (\Throwable $jxN67868) {
            $jcN67868 = \JR::caught($jxN67868);
            if (($jcN67868 is \java\lang\Exception)) {
                $e = $jcN67868;
            $logUtil->put_4($commonStrings->EXCEPTION, \JR::classOf('\org\allbinary\graphics\color\ColorCacheFactory'), $STATIC_BLOCK, $e);
            } else {
                throw $jxN67868;
            }
        }
    }

    public function initFields_ColorCacheFactory(): this {
        return $this;
    }
    
    public function jinit_ColorCacheFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorCacheFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$cacheInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorCacheFactory(): void {
    \org\allbinary\graphics\color\ColorCacheFactory::jclinit();
}

