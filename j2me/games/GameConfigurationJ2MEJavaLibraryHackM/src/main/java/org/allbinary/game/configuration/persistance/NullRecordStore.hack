// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class NullRecordStore extends \javax\microedition\rms\RecordStore {
    public static bool $jci_NullRecordStore = false;
    public static dynamic $NULL_RECORD_STORE = null;

    public static function jclinit(): void {
        if (self::$jci_NullRecordStore) {
            return;
        }
        self::$jci_NullRecordStore = true;
        self::$NULL_RECORD_STORE = (new \org\allbinary\game\configuration\persistance\NullRecordStore())->jinit_NullRecordStore_0();
    }

    public function initFields_NullRecordStore(): this {
        return $this;
    }

    public function jinit_NullRecordStore_0(): this {
        $this->jinit_RecordStore_0();
        $this->initFields_NullRecordStore();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRecordStore(): void {
    \org\allbinary\game\configuration\persistance\NullRecordStore::jclinit();
}

