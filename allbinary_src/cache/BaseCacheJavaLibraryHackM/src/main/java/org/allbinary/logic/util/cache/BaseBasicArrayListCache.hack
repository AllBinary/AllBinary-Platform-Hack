// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class BaseBasicArrayListCache extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_BaseBasicArrayListCache = false;

    public static function jclinit(): void {
        if (self::$jci_BaseBasicArrayListCache) {
            return;
        }
        self::$jci_BaseBasicArrayListCache = true;
    }

    public function initFields_BaseBasicArrayListCache(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_BaseBasicArrayListCache_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseBasicArrayListCache();
        return $this;
    }
    public function log_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('S: ');
        $stringBuffer->appendint_1($this->list->size_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseBasicArrayListCache(): void {
    \org\allbinary\logic\util\cache\BaseBasicArrayListCache::jclinit();
}

