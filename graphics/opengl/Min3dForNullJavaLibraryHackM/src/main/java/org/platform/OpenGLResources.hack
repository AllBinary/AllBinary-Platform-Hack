// Generated Code Do Not Modify
namespace org\platform;

class OpenGLResources extends \java\lang\Object_ {
    public static bool $jci_OpenGLResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLResources) {
            return;
        }
        self::$jci_OpenGLResources = true;
        self::$instance = (new \org\platform\OpenGLResources())->jinit_OpenGLResources_0();
    }

    public function initFields_OpenGLResources(): this {
        return $this;
    }

    public function jinit_OpenGLResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
    }
    public function isExcluded_1(dynamic $name): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getIdentifier_3(dynamic $name, dynamic $defType, dynamic $defPackage): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function openRawResource_1(int $id): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function openRawResourceFromName_1(dynamic $resourceName): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getResourceAsStream_1(dynamic $resourceName): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPackageName_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLResources(): void {
    \org\platform\OpenGLResources::jclinit();
}

