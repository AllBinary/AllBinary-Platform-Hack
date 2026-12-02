// Generated Code Do Not Modify
namespace org\allbinary\media\image\cache;

class BufferedImagePoolSingleton extends \java\lang\Object_ {
    public static bool $jci_BufferedImagePoolSingleton = false;
    public static dynamic $poolInterface = null;

    public static function jclinit(): void {
        if (self::$jci_BufferedImagePoolSingleton) {
            return;
        }
        self::$jci_BufferedImagePoolSingleton = true;
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $STATIC_BLOCK = 'Static Block';
        $instance = 'BufferedImagePoolSingleton';
        try {
            $logUtil->putF_3($commonStrings->START, $instance, $STATIC_BLOCK);
            self::$poolInterface = \org\allbinary\logic\util\cache\PoolInterfaceFactory::getInstance_3((new \org\allbinary\media\image\cache\BufferedImageCacheableFactory())->jinit_BufferedImageCacheableFactory_0(), \org\allbinary\logic\util\cache\PoolTypeFactory::getInstance_0()->VECTOR_POOL, \org\allbinary\logic\util\cache\CachePolicyFactory::getInstance_0()->MAX_TIME_THOUSAND_MAX);
            $logUtil->putF_3($commonStrings->END, $instance, $STATIC_BLOCK);
        } catch (\Throwable $jxN67869) {
            $jcN67869 = \JR::caught($jxN67869);
            if (($jcN67869 is \java\lang\Exception)) {
                $e = $jcN67869;
            $logUtil->put_4($commonStrings->EXCEPTION, $instance, $STATIC_BLOCK, $e);
            } else {
                throw $jxN67869;
            }
        }
    }

    public function initFields_BufferedImagePoolSingleton(): this {
        return $this;
    }
    
    public function jinit_BufferedImagePoolSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedImagePoolSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$poolInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedImagePoolSingleton(): void {
    \org\allbinary\media\image\cache\BufferedImagePoolSingleton::jclinit();
}

