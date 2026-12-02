// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Media extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\MediaInterface {
    public dynamic $data = null;
    public static bool $jci_Media = false;

    public static function jclinit(): void {
        if (self::$jci_Media) {
            return;
        }
        self::$jci_Media = true;
    }

    public function initFields_Media(): this {
        return $this;
    }
    public function jinit_Media_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Media();
        $this->data = $data;
        return $this;
    }
    public function compareTo_1(dynamic $componentInterface): bool {
        return true;
    }
    public function toString_0(): dynamic {
        return $this->data;
    }
}

<<__DynamicallyCallable>>
function jclinit_Media(): void {
    \org\allbinary\logic\system\hardware\components\linux\Media::jclinit();
}

