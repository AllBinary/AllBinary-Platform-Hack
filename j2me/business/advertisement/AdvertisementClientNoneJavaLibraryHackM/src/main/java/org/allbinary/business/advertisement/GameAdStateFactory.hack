// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class GameAdStateFactory extends \java\lang\Object_ implements \org\allbinary\business\advertisement\GameAdStateFactoryInterface {
    public dynamic $gameAdStateArray = null;
    public dynamic $gameAdState = null;
    public static bool $jci_GameAdStateFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameAdStateFactory) {
            return;
        }
        self::$jci_GameAdStateFactory = true;
        self::$instance = (new \org\allbinary\business\advertisement\GameAdStateFactory())->jinit_GameAdStateFactory_0();
    }

    public function initFields_GameAdStateFactory(): this {
        $this->gameAdStateArray = \JR::arr(vec[(new \org\allbinary\game\GameAdState())->jinit_GameAdState_1((new \org\allbinary\business\advertisement\AppNameLicensingAdConfiguration())->jinit_AppNameLicensingAdConfiguration_0())]);
        $this->gameAdState = $this->gameAdStateArray->a[0];
        return $this;
    }

    public function jinit_GameAdStateFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameAdStateFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getCurrentInstance_0(): dynamic {
        return $this->gameAdState;
    }
    public function getInstanceForApp_1(dynamic $softwareInformation): dynamic {
        $this->gameAdState = $this->gameAdStateArray->a[0];
        return $this->gameAdStateArray->a[0];
    }
    public function isEnabled_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameAdStateFactory(): void {
    \org\allbinary\business\advertisement\GameAdStateFactory::jclinit();
}

