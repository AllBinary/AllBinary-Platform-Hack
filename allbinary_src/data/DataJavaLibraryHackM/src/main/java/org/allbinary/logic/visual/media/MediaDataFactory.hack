// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\media;

class MediaDataFactory extends \java\lang\Object_ {
    public dynamic $AVI = null;
    public dynamic $BMP = null;
    public dynamic $CEL = null;
    public dynamic $FITS = null;
    public dynamic $FLI = null;
    public dynamic $GBR = null;
    public dynamic $GIF = null;
    public dynamic $GIH = null;
    public dynamic $JPG = null;
    public dynamic $PIX = null;
    public dynamic $PNG = null;
    public dynamic $PNM = null;
    public dynamic $PSD = null;
    public dynamic $PSP = null;
    public dynamic $PS = null;
    public dynamic $SGI = null;
    public dynamic $SWF = null;
    public dynamic $TGA = null;
    public dynamic $TIFF = null;
    public dynamic $WMF = null;
    public static bool $jci_MediaDataFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MediaDataFactory) {
            return;
        }
        self::$jci_MediaDataFactory = true;
        self::$instance = (new \org\allbinary\logic\visual\media\MediaDataFactory())->jinit_MediaDataFactory_0();
    }

    public function initFields_MediaDataFactory(): this {
        $this->AVI = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('avi');
        $this->BMP = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('bmp');
        $this->CEL = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('cel');
        $this->FITS = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('fits');
        $this->FLI = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('fli');
        $this->GBR = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('gbr');
        $this->GIF = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('gif');
        $this->GIH = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('gih');
        $this->JPG = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('jpg');
        $this->PIX = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('pix');
        $this->PNG = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('png');
        $this->PNM = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('pnm');
        $this->PSD = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('psd');
        $this->PSP = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('psp');
        $this->PS = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('ps');
        $this->SGI = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('SGI');
        $this->SWF = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('swf');
        $this->TGA = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('tga');
        $this->TIFF = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('tiff');
        $this->WMF = (new \org\allbinary\logic\visual\media\MediaData())->jinit_MediaData_1('wmf');
        return $this;
    }

    public function jinit_MediaDataFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MediaDataFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_MediaDataFactory(): void {
    \org\allbinary\logic\visual\media\MediaDataFactory::jclinit();
}

