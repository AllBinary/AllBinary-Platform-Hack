// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABHashMap extends \java\util\HashMap {
    public static bool $jci_ABHashMap = false;

    public static function jclinit(): void {
        if (self::$jci_ABHashMap) {
            return;
        }
        self::$jci_ABHashMap = true;
    }

    public function initFields_ABHashMap(): this {
        return $this;
    }

    public function jinit_ABHashMap_0(): this {
        $this->jinit_HashMap_0();
        $this->initFields_ABHashMap();
        return $this;
    }
    public function size_0(): int {
        return parent::size_0();
    }
    public function isEmpty_0(): bool {
        return parent::isEmpty_0();
    }
    public function get_1(dynamic $key): dynamic {
        return parent::get_1($key);
    }
    public function containsKey_1(dynamic $key): bool {
        return parent::containsKey_1($key);
    }
    public function put_2(dynamic $key, dynamic $value): dynamic {
        return parent::put_2($key, $value);
    }
    public function putAll_1(dynamic $map): void {
        parent::putAll_1($map);
    }
    public function remove_1(dynamic $key): dynamic {
        return parent::remove_1($key);
    }
    public function clear_0(): void {
        parent::clear_0();
    }
    public function containsValue_1(dynamic $value): bool {
        return parent::containsValue_1($value);
    }
    public function keySet_0(): dynamic {
        return parent::keySet_0();
    }
    public function entrySet_0(): dynamic {
        return parent::entrySet_0();
    }
    public function getOrDefault_2(dynamic $key, dynamic $defaultValue): dynamic {
        return parent::getOrDefault_2($key, $defaultValue);
    }
    public function putIfAbsent_2(dynamic $key, dynamic $value): dynamic {
        return parent::putIfAbsent_2($key, $value);
    }
    public function clone_0(): dynamic {
        return parent::clone_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ABHashMap(): void {
    \org\allbinary\util\ABHashMap::jclinit();
}

