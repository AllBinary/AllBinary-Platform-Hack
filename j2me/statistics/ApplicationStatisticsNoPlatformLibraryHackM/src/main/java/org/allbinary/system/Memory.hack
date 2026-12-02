// Generated Code Do Not Modify
namespace org\allbinary\system;

class Memory extends \java\lang\Object_ {
    public static bool $jci_Memory = false;

    public static function jclinit(): void {
        if (self::$jci_Memory) {
            return;
        }
        self::$jci_Memory = true;
    }

    public function initFields_Memory(): this {
        return $this;
    }

    public function jinit_Memory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Memory();
        return $this;
    }
    public static function getInfo_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_Memory(): void {
    \org\allbinary\system\Memory::jclinit();
}

