// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\topview;

class BasicTopViewGeographicMapStrings extends \java\lang\Object_ {
    public dynamic $DEFAULT = null;
    public dynamic $OTHER = null;
    public dynamic $WALL = null;
    public dynamic $OFF_MAP = null;
    public dynamic $FLOOR = null;
    public dynamic $DOOR = null;
    public dynamic $STAIRS_UP = null;
    public dynamic $STAIRS_DOWN = null;
    public static bool $jci_BasicTopViewGeographicMapStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicTopViewGeographicMapStrings) {
            return;
        }
        self::$jci_BasicTopViewGeographicMapStrings = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\topview\BasicTopViewGeographicMapStrings())->jinit_BasicTopViewGeographicMapStrings_0();
    }

    public function initFields_BasicTopViewGeographicMapStrings(): this {
        $this->DEFAULT = 'Default';
        $this->OTHER = 'Other';
        $this->WALL = 'Wall';
        $this->OFF_MAP = 'OffMap';
        $this->FLOOR = 'Floor';
        $this->DOOR = 'Door';
        $this->STAIRS_UP = 'StairsUp';
        $this->STAIRS_DOWN = 'StairsDown';
        return $this;
    }

    public function jinit_BasicTopViewGeographicMapStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicTopViewGeographicMapStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTopViewGeographicMapStrings(): void {
    \org\allbinary\media\graphics\geography\map\topview\BasicTopViewGeographicMapStrings::jclinit();
}

