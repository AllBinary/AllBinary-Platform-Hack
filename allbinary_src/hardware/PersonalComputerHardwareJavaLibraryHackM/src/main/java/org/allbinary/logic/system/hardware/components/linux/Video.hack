// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Video extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\VideoInterface {
    public dynamic $data = null;
    public static bool $jci_Video = false;

    public static function jclinit(): void {
        if (self::$jci_Video) {
            return;
        }
        self::$jci_Video = true;
    }

    public function initFields_Video(): this {
        return $this;
    }
    public function jinit_Video_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Video();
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
function jclinit_Video(): void {
    \org\allbinary\logic\system\hardware\components\linux\Video::jclinit();
}

