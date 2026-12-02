// Generated Code Do Not Modify
namespace org\allbinary\input\media\image\capture;

class CapturedBufferedImagesCacheSingleton extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_CapturedBufferedImagesCacheSingleton = false;
    public static dynamic $cacheInterface = null;

    public static function jclinit(): void {
        if (self::$jci_CapturedBufferedImagesCacheSingleton) {
            return;
        }
        self::$jci_CapturedBufferedImagesCacheSingleton = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        $instance = 'CapturedBufferedImagesCacheSingleton';
        try {
            $logUtil->putF_3($commonStrings->START, $instance, $STATIC_BLOCK);
            self::$cacheInterface = \org\allbinary\logic\util\cache\CacheInterfaceFactory::getInstance_2((\org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->SET), (\org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->ONE_MINUTE_FIVE_MAX));
            $logUtil->putF_3($commonStrings->END, $instance, $STATIC_BLOCK);
        } catch (\Throwable $jxN68049) {
            $jcN68049 = \JR::caught($jxN68049);
            if (($jcN68049 is \java\lang\Exception)) {
                $e = $jcN68049;
            $logUtil->put_4($commonStrings->EXCEPTION, $instance, $STATIC_BLOCK, $e);
            } else {
                throw $jxN68049;
            }
        }
    }

    public function initFields_CapturedBufferedImagesCacheSingleton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CapturedBufferedImagesCacheSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CapturedBufferedImagesCacheSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$cacheInterface;
    }
    
}

<<__DynamicallyCallable>>
function jclinit_CapturedBufferedImagesCacheSingleton(): void {
    \org\allbinary\input\media\image\capture\CapturedBufferedImagesCacheSingleton::jclinit();
}

