// Generated Code Do Not Modify
namespace org\allbinary\business;

class DynamicObjectData extends \java\lang\Object_ {
    public static bool $jci_DynamicObjectData = false;
    public static dynamic $NAME = 'DYNAMICCOMPONENT_NAME';

    public static function jclinit(): void {
        if (self::$jci_DynamicObjectData) {
            return;
        }
        self::$jci_DynamicObjectData = true;
    }

    public function initFields_DynamicObjectData(): this {
        return $this;
    }
    public function jinit_DynamicObjectData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DynamicObjectData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DynamicObjectData(): void {
    \org\allbinary\business\DynamicObjectData::jclinit();
}

