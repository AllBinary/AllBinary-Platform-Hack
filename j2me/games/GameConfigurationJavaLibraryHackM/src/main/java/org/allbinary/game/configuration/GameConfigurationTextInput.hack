// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameConfigurationTextInput extends \java\lang\Object_ {
    public dynamic $label = null;
    public dynamic $text = null;
    public static bool $jci_GameConfigurationTextInput = false;
    public static dynamic $hashtable = null;
    public static dynamic $SIMULATOR_IP = null;
    public static dynamic $SIMULATOR_PORT = null;

    public static function jclinit(): void {
        if (self::$jci_GameConfigurationTextInput) {
            return;
        }
        self::$jci_GameConfigurationTextInput = true;
        self::$hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        self::$SIMULATOR_IP = (new \org\allbinary\game\configuration\GameConfigurationTextInput())->jinit_GameConfigurationTextInput_2('IP: ', '192.168.1.3');
        self::$SIMULATOR_PORT = (new \org\allbinary\game\configuration\GameConfigurationTextInput())->jinit_GameConfigurationTextInput_2('Port: ', '8010');
    }

    public function initFields_GameConfigurationTextInput(): this {
        $this->label = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->text = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_GameConfigurationTextInput_2(dynamic $label, dynamic $text): this {
        $this->jinit_Object_0();
        $this->initFields_GameConfigurationTextInput();
        $this->setText_1($text);
        $this->setLabel_1($label);
        self::$hashtable->put_2($this->getLabel_0(), $this);
        return $this;
    }
    public static function update_1(dynamic $textField): void {
        $anyType = $textField->getLabel_0();
        $gameConfigurationTextInput = self::$hashtable->get_1($anyType);
        $gameConfigurationTextInput->setText_1($textField->getString_0());
    }
    public function setText_1(dynamic $text): void {
        $this->text = $text;
    }
    public function getText_0(): dynamic {
        return $this->text;
    }
    public function setLabel_1(dynamic $label): void {
        $this->label = $label;
    }
    public function getLabel_0(): dynamic {
        return $this->label;
    }
    public static function getHashtable_0(): dynamic {
        return self::$hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameConfigurationTextInput(): void {
    \org\allbinary\game\configuration\GameConfigurationTextInput::jclinit();
}

