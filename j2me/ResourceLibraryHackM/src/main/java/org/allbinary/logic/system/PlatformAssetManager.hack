// Generated Code Do Not Modify
namespace org\allbinary\logic\system;

class PlatformAssetManager extends \java\lang\Object_ {
    public static bool $jci_PlatformAssetManager = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PlatformAssetManager) {
            return;
        }
        self::$jci_PlatformAssetManager = true;
        self::$instance = (new \org\allbinary\logic\system\PlatformAssetManager())->jinit_PlatformAssetManager_0();
    }

    public function initFields_PlatformAssetManager(): this {
        return $this;
    }

    public function jinit_PlatformAssetManager_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlatformAssetManager();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getResourceAsStream_1(dynamic $resource): dynamic {
        $resourceUtil = \org\allbinary\data\resource\ResourceUtil::getInstance_0();
        $inputStream = $resourceUtil->getResourceAsStream_1($resource);
        return $inputStream;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformAssetManager(): void {
    \org\allbinary\logic\system\PlatformAssetManager::jclinit();
}

