// Generated Code Do Not Modify
namespace org\allbinary\util;

class CircularIndexUtil extends \java\lang\Object_ {
    public int $index = 0;
    public int $lastIndex = 0;
    public int $size = 0;
    public static bool $jci_CircularIndexUtil = false;
    public static dynamic $NULL_CIRCULAR_INDEX_UTIL = null;

    public static function jclinit(): void {
        if (self::$jci_CircularIndexUtil) {
            return;
        }
        self::$jci_CircularIndexUtil = true;
        self::$NULL_CIRCULAR_INDEX_UTIL = (new \org\allbinary\util\CircularIndexUtil())->jinit_CircularIndexUtil_2(0, 0);
    }

    public function initFields_CircularIndexUtil(): this {
        $this->index = 0;
        $this->lastIndex = 0;
        $this->size = 0;
        return $this;
    }
    public function jinit_CircularIndexUtil_2(int $index, int $size): this {
        $this->jinit_Object_0();
        $this->initFields_CircularIndexUtil();
        $this->setSize_1($size);
        $this->setIndex_1($index);
        return $this;
    }
    public function next_0(): int {
        if (($this->index >= $this->lastIndex)) {
            $this->index = 0;
        } else {
            $this->index = \JR::i32($this->index + 1);
        }
        return $this->index;
    }
    public function previous_0(): int {
        if (($this->index < 1)) {
            $this->index = $this->lastIndex;
        } else {
            $this->index = \JR::i32($this->index - 1);
        }
        return $this->index;
    }
    public function setIndex_1(int $index): void {
        if (($index > $this->lastIndex)) {
            return;
        }
        $this->index = $index;
    }
    public function getIndex_0(): int {
        return $this->index;
    }
    public static function createInstance_1(int $max): dynamic {
        return (new \org\allbinary\util\CircularIndexUtil())->jinit_CircularIndexUtil_2(0, $max);
    }
    public static function createInstanceAt_2(int $index, int $max): dynamic {
        return (new \org\allbinary\util\CircularIndexUtil())->jinit_CircularIndexUtil_2($index, $max);
    }
    public function setSize_1(int $size): void {
        $this->size = $size;
        $this->lastIndex = \JR::i32($size - 1);
        $this->index = 0;
    }
    public function getSize_0(): int {
        return $this->size;
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->INDEX_LABEL)->appendint_1($this->index)->append_1('lastIndex: ')->appendint_1($this->lastIndex)->append_1('size: ')->appendint_1($this->size)->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CircularIndexUtil(): void {
    \org\allbinary\util\CircularIndexUtil::jclinit();
}

