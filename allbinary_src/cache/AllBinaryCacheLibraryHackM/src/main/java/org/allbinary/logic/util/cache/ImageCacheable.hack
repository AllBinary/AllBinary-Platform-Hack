// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class ImageCacheable extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_ImageCacheable = false;

    public static function jclinit(): void {
        if (self::$jci_ImageCacheable) {
            return;
        }
        self::$jci_ImageCacheable = true;
    }

    public function initFields_ImageCacheable(): this {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_ImageCacheable_2(dynamic $name, dynamic $anyType): this {
        $this->jinit_Object_0();
        $this->initFields_ImageCacheable();
        return $this;
    }
    public function getKey_0(): dynamic {
        return $this->name;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCacheable(): void {
    \org\allbinary\logic\util\cache\ImageCacheable::jclinit();
}

