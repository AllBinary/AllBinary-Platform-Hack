// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class CurrentlyPressedTouchButtonSingleton extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_CurrentlyPressedTouchButtonSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CurrentlyPressedTouchButtonSingleton) {
            return;
        }
        self::$jci_CurrentlyPressedTouchButtonSingleton = true;
        self::$instance = (new \org\allbinary\input\motion\button\CurrentlyPressedTouchButtonSingleton())->jinit_CurrentlyPressedTouchButtonSingleton_0();
    }

    public function initFields_CurrentlyPressedTouchButtonSingleton(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CurrentlyPressedTouchButtonSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CurrentlyPressedTouchButtonSingleton();
        return $this;
    }
    public function size_0(): int {
        return $this->list->size_0();
    }
    public function removeAt_1(int $index): dynamic {
        return $this->list->removeAt_1($index);
    }
    public function remove_1(dynamic $touchButtonInput): bool {
        return $this->list->remove_1($touchButtonInput);
    }
    public function get_1(int $index): dynamic {
        return $this->list->objectArray->a[$index];
    }
    public function contains_1(dynamic $touchButtonInput): bool {
        return $this->list->contains_1($touchButtonInput);
    }
    public function add_1(dynamic $touchButtonInput): void {
        $this->list->add_1($touchButtonInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_CurrentlyPressedTouchButtonSingleton(): void {
    \org\allbinary\input\motion\button\CurrentlyPressedTouchButtonSingleton::jclinit();
}

