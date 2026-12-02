// Generated Code Do Not Modify
namespace org\allbinary;

class TsUtil extends \java\lang\Object_ {
    public static bool $jci_TsUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TsUtil) {
            return;
        }
        self::$jci_TsUtil = true;
        self::$instance = (new \org\allbinary\TsUtil())->jinit_TsUtil_0();
    }

    public function initFields_TsUtil(): this {
        return $this;
    }

    public function jinit_TsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TsUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function longBitsToDouble_1(int $bits): num {
        return \java\lang\Double::longBitsToDouble_1($bits);
    }
    public function intBitsToFloat_1(int $bits): num {
        return \java\lang\Float_::intBitsToFloat_1($bits);
    }
    public function hashCode_1(dynamic $anyType): int {
        return \JV::hashCode_0($anyType);
    }
    public function waitFor_2(dynamic $any, int $timeoutMillis): void {
        $anyType = $any;
        $anyType->wait_1($timeoutMillis);
    }
    public function getRecord_2(dynamic $anyType, int $recordId): dynamic {
        $recordStore = $anyType;
        $data = \JR::nul();
        {
            $data = \JR::newArray($recordStore->getRecordSize_1($recordId), 0);
            $recordStore->getRecord_3($recordId, $data, 0);
        }
        return ((\JR::alen($data) < 1) ? \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY : $data);
    }
    public function compareTo_2(dynamic $a, dynamic $b): int {
        return \JS::compareTo_1($a, $b);
    }
    public function equalIgnoreCase_2(dynamic $a, dynamic $b): bool {
        return \JS::equalsIgnoreCase_1($a, $b);
    }
    public function equalsNotstring_2(dynamic $anyType, dynamic $object2): bool {
        return \JV::equals_1($anyType, $object2);
    }
    public function getClassClassLoader_1(dynamic $anyType): dynamic {
        return \JR::getClass($anyType)->getClassLoader_0();
    }
    public function toNumberFromChar_1(int $value): int {
        return $value;
    }
    public function toNumber_1(int $value): int {
        return $value;
    }
    public function getByteArray_1(dynamic $string): dynamic {
        return \JS::getBytes_0($string);
    }
    public function isItemListener_1(dynamic $owner): bool {
        if (($owner is \javax\microedition\lcdui\Form)) {
            return true;
        } else {
            return false;
        }
    }
    public function gc_0(): void {
        \java\lang\System::gc_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TsUtil(): void {
    \org\allbinary\TsUtil::jclinit();
}

