// Generated Code Do Not Modify
namespace org\allbinary\audio;

class AudioContentTypeData extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_AudioContentTypeData = false;

    public static function jclinit(): void {
        if (self::$jci_AudioContentTypeData) {
            return;
        }
        self::$jci_AudioContentTypeData = true;
    }

    public function initFields_AudioContentTypeData(): this {
        return $this;
    }
    public function jinit_AudioContentTypeData_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_AudioContentTypeData();
        $this->name = $name;
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_AudioContentTypeData(): void {
    \org\allbinary\audio\AudioContentTypeData::jclinit();
}

