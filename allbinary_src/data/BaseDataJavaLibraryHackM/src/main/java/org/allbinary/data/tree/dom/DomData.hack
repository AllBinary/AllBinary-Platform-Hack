// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class DomData extends \java\lang\Object_ {
    public static bool $jci_DomData = false;
    public static dynamic $ID = 'id';
    public static dynamic $CHILD = 'child';
    public static dynamic $NAME = 'name';
    public static dynamic $VALUE = 'value';
    public static dynamic $INDEX = 'index';

    public static function jclinit(): void {
        if (self::$jci_DomData) {
            return;
        }
        self::$jci_DomData = true;
    }

    public function initFields_DomData(): this {
        return $this;
    }
    public function jinit_DomData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DomData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DomData(): void {
    \org\allbinary\data\tree\dom\DomData::jclinit();
}

