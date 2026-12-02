// Generated Code Do Not Modify
namespace org\allbinary\animation;

class ShapeTypeFactory extends \java\lang\Object_ {
    public dynamic $KEY_LINE = null;
    public dynamic $KEY_CIRCLE = null;
    public dynamic $KEY_RECTANGLE = null;
    public dynamic $KEY_RECT = null;
    public dynamic $LINE = null;
    public dynamic $CIRCLE = null;
    public dynamic $RECTANGLE = null;
    public static bool $jci_ShapeTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ShapeTypeFactory) {
            return;
        }
        self::$jci_ShapeTypeFactory = true;
        self::$instance = (new \org\allbinary\animation\ShapeTypeFactory())->jinit_ShapeTypeFactory_0();
    }

    public function initFields_ShapeTypeFactory(): this {
        $this->KEY_LINE = 'line';
        $this->KEY_CIRCLE = 'circle';
        $this->KEY_RECTANGLE = 'rectangle';
        $this->KEY_RECT = 'rect';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ShapeTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShapeTypeFactory();
        $this->LINE = (new \org\allbinary\animation\ShapeType())->jinit_ShapeType_1($this->KEY_LINE);
        $this->CIRCLE = (new \org\allbinary\animation\ShapeType())->jinit_ShapeType_1($this->KEY_CIRCLE);
        $this->RECTANGLE = (new \org\allbinary\animation\ShapeType())->jinit_ShapeType_1($this->KEY_RECTANGLE);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShapeTypeFactory(): void {
    \org\allbinary\animation\ShapeTypeFactory::jclinit();
}

