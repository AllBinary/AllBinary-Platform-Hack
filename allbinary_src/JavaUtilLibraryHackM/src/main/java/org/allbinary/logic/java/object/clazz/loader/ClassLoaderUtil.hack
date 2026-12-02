// Generated Code Do Not Modify
namespace org\allbinary\logic\java\anyType\clazz\loader;

class ClassLoaderUtil extends \java\lang\Object_ {
    public static bool $jci_ClassLoaderUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ClassLoaderUtil) {
            return;
        }
        self::$jci_ClassLoaderUtil = true;
    }

    public function initFields_ClassLoaderUtil(): this {
        return $this;
    }
    public function jinit_ClassLoaderUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ClassLoaderUtil();
        return $this;
    }
    public static function getName_1(dynamic $anyType): dynamic {
        $classLoader = \JR::getClass($anyType)->getClassLoader_0();
        if (($classLoader !== null)) {
            return ('ClassLoader: ' . \JR::s(\JR::getClass($classLoader)->getName_0()));
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Unable to get ClassLoader'));
    }
}

<<__DynamicallyCallable>>
function jclinit_ClassLoaderUtil(): void {
    \org\allbinary\logic\java\anyType\clazz\loader\ClassLoaderUtil::jclinit();
}

