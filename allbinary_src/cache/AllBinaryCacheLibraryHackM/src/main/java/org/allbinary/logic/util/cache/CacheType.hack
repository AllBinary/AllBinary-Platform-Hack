// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class CacheType extends \java\lang\Object_ {
    public dynamic $vendor = null;
    public dynamic $type = null;
    public static bool $jci_CacheType = false;

    public static function jclinit(): void {
        if (self::$jci_CacheType) {
            return;
        }
        self::$jci_CacheType = true;
    }

    public function initFields_CacheType(): this {
        return $this;
    }
    public function jinit_CacheType_2(dynamic $vendor, dynamic $type): this {
        $this->jinit_Object_0();
        $this->initFields_CacheType();
        $this->vendor = $vendor;
        $this->type = $type;
        return $this;
    }
    public function getVendor_0(): dynamic {
        return $this->vendor;
    }
    public function getType_0(): dynamic {
        return $this->type;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('CacheType: Vendor: ');
        $stringBuffer->append_1($this->getVendor_0());
        $stringBuffer->append_1(' Type: ');
        $stringBuffer->append_1($this->getType_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CacheType(): void {
    \org\allbinary\logic\util\cache\CacheType::jclinit();
}

