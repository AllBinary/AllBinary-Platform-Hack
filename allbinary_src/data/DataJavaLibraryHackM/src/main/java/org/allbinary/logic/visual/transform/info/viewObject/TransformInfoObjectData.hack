// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info\viewObject;

class TransformInfoObjectData extends \java\lang\Object_ {
    public dynamic $UNCRYPTED_EXTENSION = null;
    public dynamic $ENCRYPTED_EXTENSION = null;
    public static bool $jci_TransformInfoObjectData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoObjectData) {
            return;
        }
        self::$jci_TransformInfoObjectData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\info\viewObject\TransformInfoObjectData())->jinit_TransformInfoObjectData_0();
    }

    public function initFields_TransformInfoObjectData(): this {
        $this->UNCRYPTED_EXTENSION = 'class';
        $this->ENCRYPTED_EXTENSION = 'abw';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TransformInfoObjectData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoObjectData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoObjectData(): void {
    \org\allbinary\logic\visual\transform\info\viewObject\TransformInfoObjectData::jclinit();
}

