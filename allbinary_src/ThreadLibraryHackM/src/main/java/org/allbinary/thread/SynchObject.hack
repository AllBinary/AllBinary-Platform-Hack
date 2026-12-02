// Generated Code Do Not Modify
namespace org\allbinary\thread;

class SynchObject extends \java\lang\Object_ {
    public static bool $jci_SynchObject = false;

    public static function jclinit(): void {
        if (self::$jci_SynchObject) {
            return;
        }
        self::$jci_SynchObject = true;
    }

    public function initFields_SynchObject(): this {
        return $this;
    }

    public function jinit_SynchObject_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SynchObject();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SynchObject(): void {
    \org\allbinary\thread\SynchObject::jclinit();
}

