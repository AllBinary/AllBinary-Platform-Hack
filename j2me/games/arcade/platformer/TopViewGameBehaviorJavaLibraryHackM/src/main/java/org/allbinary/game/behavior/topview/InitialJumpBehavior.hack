// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview;

class InitialJumpBehavior extends \java\lang\Object_ {
    public static bool $jci_InitialJumpBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_InitialJumpBehavior) {
            return;
        }
        self::$jci_InitialJumpBehavior = true;
    }

    public function initFields_InitialJumpBehavior(): this {
        return $this;
    }

    public function jinit_InitialJumpBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitialJumpBehavior();
        return $this;
    }
    public function process_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_InitialJumpBehavior(): void {
    \org\allbinary\game\behavior\topview\InitialJumpBehavior::jclinit();
}

