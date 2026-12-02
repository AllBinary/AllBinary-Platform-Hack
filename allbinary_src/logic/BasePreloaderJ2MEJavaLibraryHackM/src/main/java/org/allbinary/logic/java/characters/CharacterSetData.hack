// Generated Code Do Not Modify
namespace org\allbinary\logic\java\characters;

class CharacterSetData extends \java\lang\Object_ {
    public dynamic $US_ASCII = null;
    public dynamic $ISO_8859_1 = null;
    public dynamic $UTF_8 = null;
    public dynamic $UTF_16 = null;
    public dynamic $UTF_16BE = null;
    public dynamic $UTF_16LE = null;
    public static bool $jci_CharacterSetData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CharacterSetData) {
            return;
        }
        self::$jci_CharacterSetData = true;
        self::$instance = (new \org\allbinary\logic\java\characters\CharacterSetData())->jinit_CharacterSetData_0();
    }

    public function initFields_CharacterSetData(): this {
        $this->US_ASCII = 'US-ASCII';
        $this->ISO_8859_1 = 'ISO-8859-1';
        $this->UTF_8 = 'UTF-8';
        $this->UTF_16 = 'UTF-16';
        $this->UTF_16BE = 'UTF-16BE';
        $this->UTF_16LE = 'UTF-16LE';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CharacterSetData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CharacterSetData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CharacterSetData(): void {
    \org\allbinary\logic\java\characters\CharacterSetData::jclinit();
}

