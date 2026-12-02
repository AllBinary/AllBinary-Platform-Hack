// Generated Code Do Not Modify
namespace views;

class ValidationOnlyTempUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ValidationOnlyTempUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ValidationOnlyTempUtil) {
            return;
        }
        self::$jci_ValidationOnlyTempUtil = true;
        self::$instance = (new \views\ValidationOnlyTempUtil())->jinit_ValidationOnlyTempUtil_0();
    }

    public function initFields_ValidationOnlyTempUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ValidationOnlyTempUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ValidationOnlyTempUtil();
        return $this;
    }
    public function view_1(dynamic $validationComponentInterface): dynamic {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('View Name: ' . \JR::s($validationComponentInterface->getTransformInfoInterface_0()->getName_0())), $this, 'view()');
            }
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        } catch (\Throwable $jxN69006) {
            $jcN69006 = \JR::caught($jxN69006);
            if (($jcN69006 is \java\lang\Exception)) {
                $e = $jcN69006;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69006;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidationOnlyTempUtil(): void {
    \views\ValidationOnlyTempUtil::jclinit();
}

