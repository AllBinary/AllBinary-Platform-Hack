// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\widgets\logo;

class LogoData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $IMAGEPATH = null;
    public dynamic $IMAGEFILENAME = null;
    public dynamic $IMAGE = null;
    public static bool $jci_LogoData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LogoData) {
            return;
        }
        self::$jci_LogoData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoData())->jinit_LogoData_0();
    }

    public function initFields_LogoData(): this {
        $this->NAME = 'LOGO_NAME';
        $this->IMAGEPATH = 'LOGO_IMAGE_PATH';
        $this->IMAGEFILENAME = 'LOGO_IMAGE_FILE_NAME';
        $this->IMAGE = 'LOGO_IMAGE';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LogoData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogoData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogoData(): void {
    \org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoData::jclinit();
}

