// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic;

class GenericConfigData extends \java\lang\Object_ {
    public static bool $jci_GenericConfigData = false;
    public static dynamic $RELATIVE_PATH = './';
    public static dynamic $CONFIG_PATH = 'modules/configs/';
    public static dynamic $MODULE_RELATIVE_PATH = null;
    public static dynamic $GAME_MODULE_RELATIVE_PATH = null;
    public static dynamic $MMO_GAME_MODULE_RELATIVE_PATH = null;
    public static dynamic $FREE_MMO_GAME_MODULE_RELATIVE_PATH = 'free/';

    public static function jclinit(): void {
        if (self::$jci_GenericConfigData) {
            return;
        }
        self::$jci_GenericConfigData = true;
        self::$MODULE_RELATIVE_PATH = ((\JR::s(self::$RELATIVE_PATH) . \JR::s(self::$CONFIG_PATH)) . 'allbinary/input/automation/module/');
        self::$GAME_MODULE_RELATIVE_PATH = (\JR::s(self::$MODULE_RELATIVE_PATH) . 'game/');
        self::$MMO_GAME_MODULE_RELATIVE_PATH = (\JR::s(self::$GAME_MODULE_RELATIVE_PATH) . 'mmog/');
    }

    public function initFields_GenericConfigData(): this {
        return $this;
    }
    public function jinit_GenericConfigData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericConfigData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericConfigData(): void {
    \org\allbinary\input\automation\module\generic\GenericConfigData::jclinit();
}

