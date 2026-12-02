// Generated Code Do Not Modify
namespace bundle\input\automation;

class ServiceReferenceMap extends \java\lang\Object_ implements \java\util\Map {
    public dynamic $serviceReference = null;
    public static bool $jci_ServiceReferenceMap = false;

    public static function jclinit(): void {
        if (self::$jci_ServiceReferenceMap) {
            return;
        }
        self::$jci_ServiceReferenceMap = true;
    }

    public function initFields_ServiceReferenceMap(): this {
        return $this;
    }
    public function jinit_ServiceReferenceMap_1(dynamic $serviceReference): this {
        $this->jinit_Object_0();
        $this->initFields_ServiceReferenceMap();
        $this->serviceReference = $serviceReference;
        return $this;
    }
    public function size_0(): int {
        return -1;
    }
    public function isEmpty_0(): bool {
        return false;
    }
    public function containsKey_1(dynamic $key): bool {
        return false;
    }
    public function containsValue_1(dynamic $value): bool {
        return false;
    }
    public function get_1(dynamic $key): dynamic {
        return $this->serviceReference->getProperty_1($key);
    }
    public function put_2(dynamic $key, dynamic $value): dynamic {
        return null;
    }
    public function remove_1(dynamic $key): dynamic {
        return null;
    }
    public function putAll_1(dynamic $m): void {
    }
    public function clear_0(): void {
    }
    public function keySet_0(): dynamic {
        $keyStringArray = $this->serviceReference->getPropertyKeys_0();
        return null;
    }
    public function values_0(): dynamic {
        return null;
    }
    public function entrySet_0(): dynamic {
        return null;
    }
    public static function toString_1(dynamic $map): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ServiceReferenceMap(): void {
    \bundle\input\automation\ServiceReferenceMap::jclinit();
}

