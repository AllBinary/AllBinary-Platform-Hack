// Generated Code Do Not Modify
namespace org\allbinary\game\tracking;

class Tracking extends \java\lang\Object_ {
    public static bool $jci_Tracking = false;

    public static function jclinit(): void {
        if (self::$jci_Tracking) {
            return;
        }
        self::$jci_Tracking = true;
    }

    public function initFields_Tracking(): this {
        return $this;
    }
    public function jinit_Tracking_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Tracking();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_Tracking(): void {
    \org\allbinary\game\tracking\Tracking::jclinit();
}

