// Generated Code Do Not Modify
namespace org\allbinary\android;

class NullParcelable extends \java\lang\Object_ implements \android\os\Parcelable {
    public static bool $jci_NullParcelable = false;
    public static dynamic $NULL_PARCELABLE = null;

    public static function jclinit(): void {
        if (self::$jci_NullParcelable) {
            return;
        }
        self::$jci_NullParcelable = true;
        self::$NULL_PARCELABLE = (new \org\allbinary\android\NullParcelable())->jinit_NullParcelable_0();
    }

    public function initFields_NullParcelable(): this {
        return $this;
    }

    public function jinit_NullParcelable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullParcelable();
        return $this;
    }
    public function describeContents_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function writeToParcel_2(dynamic $dest, int $flags): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullParcelable(): void {
    \org\allbinary\android\NullParcelable::jclinit();
}

