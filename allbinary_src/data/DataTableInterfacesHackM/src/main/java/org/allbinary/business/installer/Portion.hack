// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class Portion extends \java\lang\Object_ {
    public dynamic $current = null;
    public dynamic $total = null;
    public static bool $jci_Portion = false;

    public static function jclinit(): void {
        if (self::$jci_Portion) {
            return;
        }
        self::$jci_Portion = true;
    }

    public function initFields_Portion(): this {
        return $this;
    }
    public function jinit_Portion_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_Portion();
        $this->current = $hashMap->get_1('current');
        $this->total = $hashMap->get_1('total');
        return $this;
    }
    public function getCurrent_0(): dynamic {
        return $this->current;
    }
    public function getTotal_0(): dynamic {
        return $this->total;
    }
}

<<__DynamicallyCallable>>
function jclinit_Portion(): void {
    \org\allbinary\business\installer\Portion::jclinit();
}

