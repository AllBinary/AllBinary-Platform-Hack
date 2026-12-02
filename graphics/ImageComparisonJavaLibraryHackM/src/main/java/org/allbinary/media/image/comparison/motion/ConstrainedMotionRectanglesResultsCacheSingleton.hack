// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\motion;

class ConstrainedMotionRectanglesResultsCacheSingleton extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ConstrainedMotionRectanglesResultsCacheSingleton = false;
    public static dynamic $cacheInterface = null;

    public static function jclinit(): void {
        if (self::$jci_ConstrainedMotionRectanglesResultsCacheSingleton) {
            return;
        }
        self::$jci_ConstrainedMotionRectanglesResultsCacheSingleton = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        $instance = 'MotionRectanglesResultsCacheSingleton';
        try {
            $logUtil->putF_3($commonStrings->START, $instance, $STATIC_BLOCK);
            self::$cacheInterface = \org\allbinary\logic\util\cache\CacheInterfaceFactory::getInstance_2(\org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->CACHE, \org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->ONE_MINUTE_FIVE_MAX);
            $logUtil->putF_3($commonStrings->END, $instance, $STATIC_BLOCK);
        } catch (\Throwable $jxN67912) {
            $jcN67912 = \JR::caught($jxN67912);
            if (($jcN67912 is \java\lang\Exception)) {
                $e = $jcN67912;
            $logUtil->put_4($commonStrings->EXCEPTION, $instance, $STATIC_BLOCK, $e);
            } else {
                throw $jxN67912;
            }
        }
    }

    public function initFields_ConstrainedMotionRectanglesResultsCacheSingleton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    
    public function jinit_ConstrainedMotionRectanglesResultsCacheSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ConstrainedMotionRectanglesResultsCacheSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$cacheInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_ConstrainedMotionRectanglesResultsCacheSingleton(): void {
    \org\allbinary\media\image\comparison\motion\ConstrainedMotionRectanglesResultsCacheSingleton::jclinit();
}

