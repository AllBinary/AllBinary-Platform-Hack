// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class PoolType extends \java\lang\Object_ {
    public dynamic $cacheType = null;
    public static bool $jci_PoolType = false;

    public static function jclinit(): void {
        if (self::$jci_PoolType) {
            return;
        }
        self::$jci_PoolType = true;
    }

    public function initFields_PoolType(): this {
        return $this;
    }
    public function jinit_PoolType_1(dynamic $cacheType): this {
        $this->jinit_Object_0();
        $this->initFields_PoolType();
        $this->cacheType = $cacheType;
        return $this;
    }
    public function getCacheType_0(): dynamic {
        return $this->cacheType;
    }
    public function toString_0(): dynamic {
        $POOL_TYPE = 'PoolType: ';
        return (\JR::s($POOL_TYPE) . \JR::s($this->getCacheType_0()->toString_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_PoolType(): void {
    \org\allbinary\logic\util\cache\PoolType::jclinit();
}

