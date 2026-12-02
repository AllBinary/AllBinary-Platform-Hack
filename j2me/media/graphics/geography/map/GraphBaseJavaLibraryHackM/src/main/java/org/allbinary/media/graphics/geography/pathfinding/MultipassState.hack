// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class MultipassState extends \java\lang\Object_ {
    public int $step = 0;
    public int $iteration = 0;
    public int $iteration2 = 0;
    public static bool $jci_MultipassState = false;

    public static function jclinit(): void {
        if (self::$jci_MultipassState) {
            return;
        }
        self::$jci_MultipassState = true;
    }

    public function initFields_MultipassState(): this {
        return $this;
    }

    public function jinit_MultipassState_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MultipassState();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipassState(): void {
    \org\allbinary\media\graphics\geography\pathfinding\MultipassState::jclinit();
}

