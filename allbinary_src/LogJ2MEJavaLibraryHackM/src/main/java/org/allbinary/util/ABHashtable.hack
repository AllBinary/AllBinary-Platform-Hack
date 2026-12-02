// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABHashtable extends \java\util\Hashtable {
    public static bool $jci_ABHashtable = false;

    public static function jclinit(): void {
        if (self::$jci_ABHashtable) {
            return;
        }
        self::$jci_ABHashtable = true;
    }

    public function initFields_ABHashtable(): this {
        return $this;
    }
    public function jinit_ABHashtable_1(int $initialCapacity): this {
        $this->jinit_Hashtable_1($initialCapacity);
        $this->initFields_ABHashtable();
        return $this;
    }
    public function jinit_ABHashtable_0(): this {
        $this->jinit_Hashtable_0();
        $this->initFields_ABHashtable();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABHashtable(): void {
    \org\allbinary\util\ABHashtable::jclinit();
}

