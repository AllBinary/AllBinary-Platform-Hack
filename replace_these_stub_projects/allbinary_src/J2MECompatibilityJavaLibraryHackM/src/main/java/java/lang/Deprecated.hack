// Generated Code Do Not Modify
namespace java\lang;

class Deprecated extends \java\lang\Object_ {
    public static bool $jci_Deprecated = false;

    public static function jclinit(): void {
        if (self::$jci_Deprecated) {
            return;
        }
        self::$jci_Deprecated = true;
    }

    public function initFields_Deprecated(): this {
        return $this;
    }

    public function jinit_Deprecated_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Deprecated();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_Deprecated(): void {
    \java\lang\Deprecated::jclinit();
}

