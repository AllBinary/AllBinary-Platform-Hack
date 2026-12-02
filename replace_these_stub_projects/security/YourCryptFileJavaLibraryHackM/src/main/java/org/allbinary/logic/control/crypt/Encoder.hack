// Generated Code Do Not Modify
namespace org\allbinary\logic\control\crypt;

class Encoder extends \java\lang\Object_ {
    public static bool $jci_Encoder = false;

    public static function jclinit(): void {
        if (self::$jci_Encoder) {
            return;
        }
        self::$jci_Encoder = true;
    }

    public function initFields_Encoder(): this {
        return $this;
    }
    public function jinit_Encoder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Encoder();
        return $this;
    }
    public static function encode_1(dynamic $value): dynamic {
        return null;
    }
    public static function decode_1(dynamic $value): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_Encoder(): void {
    \org\allbinary\logic\control\crypt\Encoder::jclinit();
}

