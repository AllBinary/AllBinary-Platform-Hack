// Generated Code Do Not Modify
namespace org\allbinary\logic\system\loader;

class WebappClassLoaderInfo extends \java\lang\Object_ {
    public static bool $jci_WebappClassLoaderInfo = false;
    public static dynamic $classLoader = null;

    public static function jclinit(): void {
        if (self::$jci_WebappClassLoaderInfo) {
            return;
        }
        self::$jci_WebappClassLoaderInfo = true;
        self::$classLoader = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_WebappClassLoaderInfo(): this {
        return $this;
    }
    public function jinit_WebappClassLoaderInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WebappClassLoaderInfo();
        return $this;
    }
    public static function setLoader_1(dynamic $classLoader): void {
        self::$classLoader = $classLoader;
    }
    public static function getLoader_0(): dynamic {
        return self::$classLoader;
    }
}

<<__DynamicallyCallable>>
function jclinit_WebappClassLoaderInfo(): void {
    \org\allbinary\logic\system\loader\WebappClassLoaderInfo::jclinit();
}

