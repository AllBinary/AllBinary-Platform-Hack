// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfosData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $GROUP = null;
    public dynamic $ALL = null;
    public dynamic $PREVIEW = null;
    public dynamic $SMALL_PREVIEW = null;
    public static bool $jci_TransformInfosData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformInfosData) {
            return;
        }
        self::$jci_TransformInfosData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\info\TransformInfosData())->jinit_TransformInfosData_0();
    }

    public function initFields_TransformInfosData(): this {
        $this->NAME = 'TRANSFORM_INFOS_NAME';
        $this->GROUP = 'TRANSFORM_INFOS_GROUP';
        $this->ALL = 'TRANSFORM_INFOS_ALL';
        $this->PREVIEW = 'TRANSFORM_INFOS_PREVIEW';
        $this->SMALL_PREVIEW = 'TRANSFORM_INFOS_SMALL_PREVIEW';
        return $this;
    }
    public function jinit_TransformInfosData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfosData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfosData(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfosData::jclinit();
}

