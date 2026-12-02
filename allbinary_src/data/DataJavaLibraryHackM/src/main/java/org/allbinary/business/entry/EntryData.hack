// Generated Code Do Not Modify
namespace org\allbinary\business\entry;

class EntryData extends \java\lang\Object_ {
    public dynamic $ID = null;
    public dynamic $ENCRYPTION = null;
    public dynamic $TIMECREATED = null;
    public dynamic $LASTMODIFIED = null;
    public dynamic $DEFAULT = null;
    public dynamic $SPECIAL = null;
    public dynamic $ENABLE = null;
    public dynamic $YES = null;
    public dynamic $NO = null;
    public static bool $jci_EntryData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_EntryData) {
            return;
        }
        self::$jci_EntryData = true;
        self::$instance = (new \org\allbinary\business\entry\EntryData())->jinit_EntryData_0();
    }

    public function initFields_EntryData(): this {
        $this->ID = 'ENTRY_ID';
        $this->ENCRYPTION = 'ENTRY_ENCRYPTION';
        $this->TIMECREATED = 'ENTRY_TIMECREATED';
        $this->LASTMODIFIED = 'ENTRY_LASTMODIFIED';
        $this->DEFAULT = 'ENTRY_DEFAULT';
        $this->SPECIAL = 'ENTRY_SPECIAL';
        $this->ENABLE = 'ENTRY_ENABLE';
        $this->YES = 'Yes';
        $this->NO = 'No';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_EntryData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EntryData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EntryData(): void {
    \org\allbinary\business\entry\EntryData::jclinit();
}

