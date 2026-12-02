// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class NullRecordComparator extends \java\lang\Object_ implements \javax\microedition\rms\RecordComparator {
    public static bool $jci_NullRecordComparator = false;
    public static dynamic $NULL_RECORD_COMPARATOR = null;

    public static function jclinit(): void {
        if (self::$jci_NullRecordComparator) {
            return;
        }
        self::$jci_NullRecordComparator = true;
        self::$NULL_RECORD_COMPARATOR = (new \org\allbinary\game\configuration\persistance\NullRecordComparator())->jinit_NullRecordComparator_0();
    }

    public function initFields_NullRecordComparator(): this {
        return $this;
    }

    public function jinit_NullRecordComparator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullRecordComparator();
        return $this;
    }
    public function compare_2(dynamic $rec1, dynamic $rec2): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRecordComparator(): void {
    \org\allbinary\game\configuration\persistance\NullRecordComparator::jclinit();
}

