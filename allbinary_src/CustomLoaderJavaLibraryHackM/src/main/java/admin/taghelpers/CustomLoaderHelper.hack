// Generated Code Do Not Modify
namespace admin\taghelpers;

class CustomLoaderHelper extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_CustomLoaderHelper = false;

    public static function jclinit(): void {
        if (self::$jci_CustomLoaderHelper) {
            return;
        }
        self::$jci_CustomLoaderHelper = true;
    }

    public function initFields_CustomLoaderHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CustomLoaderHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_Object_0();
        $this->initFields_CustomLoaderHelper();
        return $this;
    }
    public function jinit_CustomLoaderHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomLoaderHelper();
        return $this;
    }
    public function getWebappPath_0(): dynamic {
        try {
            return \org\allbinary\globals\URLGLOBALS::getWebappPath_0();
        } catch (\Throwable $jxN68494) {
            $jcN68494 = \JR::caught($jxN68494);
            if (($jcN68494 is \java\lang\Exception)) {
                $e = $jcN68494;
            return null;
            } else {
                throw $jxN68494;
            }
        }
    }
    public function setWebappPath_1(dynamic $path): void {
        try {
            $urlGlobals = (new \org\allbinary\globals\AppUrlGlobals())->jinit_AppUrlGlobals_0();
            $urlGlobals->setWebappPath_1($path);
            \org\allbinary\globals\URLGLOBALS::init_1($urlGlobals);
        } catch (\Throwable $jxN68609) {
            $jcN68609 = \JR::caught($jxN68609);
            if (($jcN68609 is \java\lang\Exception)) {
                $e = $jcN68609;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setWebappPath()', $e);
            }
            } else {
                throw $jxN68609;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomLoaderHelper(): void {
    \admin\taghelpers\CustomLoaderHelper::jclinit();
}

