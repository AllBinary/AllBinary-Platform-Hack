// Generated Code Do Not Modify
namespace org\allbinary\device;

class LoadTextures extends \java\lang\Object_ {
    public static bool $jci_LoadTextures = false;

    public static function jclinit(): void {
        if (self::$jci_LoadTextures) {
            return;
        }
        self::$jci_LoadTextures = true;
    }

    public function initFields_LoadTextures(): this {
        return $this;
    }

    public function jinit_LoadTextures_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LoadTextures();
        return $this;
    }
    public function load_1(dynamic $gl): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_LoadTextures(): void {
    \org\allbinary\device\LoadTextures::jclinit();
}

