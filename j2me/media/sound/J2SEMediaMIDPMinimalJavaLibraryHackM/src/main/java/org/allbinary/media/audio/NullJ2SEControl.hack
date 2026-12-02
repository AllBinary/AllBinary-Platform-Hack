// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class NullJ2SEControl extends \java\lang\Object_ implements \javax\sound\sampled\Control {
    public static bool $jci_NullJ2SEControl = false;

    public static function jclinit(): void {
        if (self::$jci_NullJ2SEControl) {
            return;
        }
        self::$jci_NullJ2SEControl = true;
    }

    public function initFields_NullJ2SEControl(): this {
        return $this;
    }
    public function jinit_NullJ2SEControl_1(dynamic $type): this {
        $this->jinit_Object_1($type);
        $this->initFields_NullJ2SEControl();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullJ2SEControl(): void {
    \org\allbinary\media\audio\NullJ2SEControl::jclinit();
}

