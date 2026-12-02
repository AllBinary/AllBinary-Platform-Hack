// Generated Code Do Not Modify
namespace org\allbinary\util;

class ImmutableBasicArrayList extends \org\allbinary\util\BasicArrayListS {
    public dynamic $name = null;
    public static bool $jci_ImmutableBasicArrayList = false;

    public static function jclinit(): void {
        if (self::$jci_ImmutableBasicArrayList) {
            return;
        }
        self::$jci_ImmutableBasicArrayList = true;
    }

    public function initFields_ImmutableBasicArrayList(): this {
        return $this;
    }
    public function jinit_ImmutableBasicArrayList_2(dynamic $name, int $size): this {
        $this->jinit_BasicArrayListS_1($size);
        $this->initFields_ImmutableBasicArrayList();
        $this->name = $name;
        return $this;
    }
    public function add_1(dynamic $e): bool {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->name, $this);
        return true;
    }
    public function addAt_2(int $index, dynamic $element): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->name, $this);
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImmutableBasicArrayList(): void {
    \org\allbinary\util\ImmutableBasicArrayList::jclinit();
}

