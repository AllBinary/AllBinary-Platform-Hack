// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class GamePersistanceStrings extends \java\lang\Object_ {
    public dynamic $SAVED_GAME_RECORD_ID = null;
    public dynamic $SAVED_GAME_CONFIGURATION_RECORD_ID = null;
    public dynamic $DEFAULT_INPUT_MAPPING_RECORD_ID = null;
    public dynamic $SAVED_INPUT_CONFIGURATION_RECORD_ID = null;
    public static bool $jci_GamePersistanceStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GamePersistanceStrings) {
            return;
        }
        self::$jci_GamePersistanceStrings = true;
        self::$instance = (new \org\allbinary\game\configuration\persistance\GamePersistanceStrings())->jinit_GamePersistanceStrings_0();
    }

    public function initFields_GamePersistanceStrings(): this {
        $this->SAVED_GAME_RECORD_ID = '_SG';
        $this->SAVED_GAME_CONFIGURATION_RECORD_ID = '_SGC';
        $this->DEFAULT_INPUT_MAPPING_RECORD_ID = '_DIM';
        $this->SAVED_INPUT_CONFIGURATION_RECORD_ID = '_SIC';
        return $this;
    }

    public function jinit_GamePersistanceStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GamePersistanceStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GamePersistanceStrings(): void {
    \org\allbinary\game\configuration\persistance\GamePersistanceStrings::jclinit();
}

