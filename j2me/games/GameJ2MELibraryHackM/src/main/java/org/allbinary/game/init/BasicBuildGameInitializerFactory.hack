// Generated Code Do Not Modify
namespace org\allbinary\game\init;

class BasicBuildGameInitializerFactory extends \java\lang\Object_ implements \org\allbinary\game\init\GameInitializationInterfaceFactoryInterface {
    public static bool $jci_BasicBuildGameInitializerFactory = false;
    public static dynamic $NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_BasicBuildGameInitializerFactory) {
            return;
        }
        self::$jci_BasicBuildGameInitializerFactory = true;
        self::$NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = (new \org\allbinary\game\init\BasicBuildGameInitializerFactory())->jinit_BasicBuildGameInitializerFactory_0();
    }

    public function initFields_BasicBuildGameInitializerFactory(): this {
        return $this;
    }

    public function jinit_BasicBuildGameInitializerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicBuildGameInitializerFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return \org\allbinary\game\init\BaseGameInitialization::$NULL_BASE_GAME_INITIALIZATION;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicBuildGameInitializerFactory(): void {
    \org\allbinary\game\init\BasicBuildGameInitializerFactory::jclinit();
}

