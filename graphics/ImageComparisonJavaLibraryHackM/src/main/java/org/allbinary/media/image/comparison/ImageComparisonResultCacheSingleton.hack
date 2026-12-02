// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison;

class ImageComparisonResultCacheSingleton extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ImageComparisonResultCacheSingleton = false;
    public static dynamic $cacheInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ImageComparisonResultCacheSingleton) {
            return;
        }
        self::$jci_ImageComparisonResultCacheSingleton = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        $instance = 'ImageComparisonCacheSingleton';
        try {
            $logUtil->putF_3($commonStrings->START, $instance, $STATIC_BLOCK);
            self::$cacheInterface = \org\allbinary\logic\util\cache\CacheInterfaceFactory::getInstance_2(\org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->CACHE, \org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->ONE_MINUTE_FIVE_MAX);
            $logUtil->putF_3($commonStrings->END, $instance, $STATIC_BLOCK);
        } catch (\Throwable $jxN67907) {
            $jcN67907 = \JR::caught($jxN67907);
            if (($jcN67907 is \java\lang\Exception)) {
                $e = $jcN67907;
            $logUtil->put_4($commonStrings->EXCEPTION, $instance, $STATIC_BLOCK, $e);
            } else {
                throw $jxN67907;
            }
        }
    }

    public function initFields_ImageComparisonResultCacheSingleton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    
    public function jinit_ImageComparisonResultCacheSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageComparisonResultCacheSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$cacheInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparisonResultCacheSingleton(): void {
    \org\allbinary\media\image\comparison\ImageComparisonResultCacheSingleton::jclinit();
}

