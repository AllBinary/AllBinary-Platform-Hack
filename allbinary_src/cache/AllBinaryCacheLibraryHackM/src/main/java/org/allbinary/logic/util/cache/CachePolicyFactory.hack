// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class CachePolicyFactory extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $MAX_TIME_THOUSAND_MAX = null;
    public dynamic $THIRTY_MINUTES_TEN_THOUSAND_MAX = null;
    public dynamic $THIRTY_MINUTES_FIFTY_THOUSAND_MAX = null;
    public dynamic $ONE_MINUTE_FIVE_MAX = null;
    public dynamic $ONE_MINUTE_TEN_MAX = null;
    public dynamic $ONE_MINUTE_ONE_HUNDRED_MAX = null;
    public static bool $jci_CachePolicyFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CachePolicyFactory) {
            return;
        }
        self::$jci_CachePolicyFactory = true;
        self::$instance = (new \org\allbinary\logic\util\cache\CachePolicyFactory())->jinit_CachePolicyFactory_0();
    }

    public function initFields_CachePolicyFactory(): this {
        $this->NAME = 'lru';
        $this->MAX_TIME_THOUSAND_MAX = (new \org\allbinary\logic\util\cache\CachePolicy())->jinit_CachePolicy_3($this->NAME, \java\lang\Long::$MAX_VALUE, 1000);
        $this->THIRTY_MINUTES_TEN_THOUSAND_MAX = (new \org\allbinary\logic\util\cache\CachePolicy())->jinit_CachePolicy_3($this->NAME, \JR::i32(\JR::i32(1000 * 60) * 30), 10000);
        $this->THIRTY_MINUTES_FIFTY_THOUSAND_MAX = (new \org\allbinary\logic\util\cache\CachePolicy())->jinit_CachePolicy_3($this->NAME, \JR::i32(\JR::i32(1000 * 60) * 30), 100000);
        $this->ONE_MINUTE_FIVE_MAX = (new \org\allbinary\logic\util\cache\CachePolicy())->jinit_CachePolicy_3($this->NAME, \JR::i32(\JR::i32(1000 * 60) * 1), 5);
        $this->ONE_MINUTE_TEN_MAX = (new \org\allbinary\logic\util\cache\CachePolicy())->jinit_CachePolicy_3($this->NAME, \JR::i32(\JR::i32(1000 * 60) * 1), 10);
        $this->ONE_MINUTE_ONE_HUNDRED_MAX = (new \org\allbinary\logic\util\cache\CachePolicy())->jinit_CachePolicy_3($this->NAME, \JR::i32(\JR::i32(1000 * 60) * 1), 100);
        return $this;
    }

    public function jinit_CachePolicyFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CachePolicyFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CachePolicyFactory(): void {
    \org\allbinary\logic\util\cache\CachePolicyFactory::jclinit();
}

