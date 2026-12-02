// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class PersistanceStrings extends \java\lang\Object_ {
    public dynamic $SAVING = null;
    public dynamic $NUMBER_OF_RECORDS = null;
    public dynamic $LOADING_ID = null;
    public dynamic $LOAD_ALL = null;
    public dynamic $DELETING_WITH_ID = null;
    public dynamic $CLOSING_RECORDSTORE = null;
    public dynamic $NOT_SAVING = null;
    public dynamic $ERROR_LOADING = null;
    public dynamic $ERROR_LOADING_ID = null;
    public dynamic $ID = null;
    public dynamic $GAME_ACTION_INPUT = null;
    public static bool $jci_PersistanceStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PersistanceStrings) {
            return;
        }
        self::$jci_PersistanceStrings = true;
        self::$instance = (new \org\allbinary\game\configuration\persistance\PersistanceStrings())->jinit_PersistanceStrings_0();
    }

    public function initFields_PersistanceStrings(): this {
        $this->SAVING = 'Saving: ';
        $this->NUMBER_OF_RECORDS = 'Number of records: ';
        $this->LOADING_ID = 'Loading data with id: ';
        $this->LOAD_ALL = 'loadAll';
        $this->DELETING_WITH_ID = 'Deleting data with id: ';
        $this->CLOSING_RECORDSTORE = 'Closing RecordStore';
        $this->NOT_SAVING = 'Not Saving: ';
        $this->ERROR_LOADING = 'Error Loading gameActionInput: ';
        $this->ERROR_LOADING_ID = 'Error Loading id: ';
        $this->ID = ' id: ';
        $this->GAME_ACTION_INPUT = ' GameActionInput: ';
        return $this;
    }

    public function jinit_PersistanceStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PersistanceStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PersistanceStrings(): void {
    \org\allbinary\game\configuration\persistance\PersistanceStrings::jclinit();
}

