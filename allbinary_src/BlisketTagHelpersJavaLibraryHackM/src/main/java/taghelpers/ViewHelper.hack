// Generated Code Do Not Modify
namespace taghelpers;

class ViewHelper extends \java\lang\Object_ implements \org\allbinary\logic\visual\transform\TransformInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $abeClientInformation = null;
    public dynamic $componentInterface = null;
    public int $NO_TYPE = 0;
    public static bool $jci_ViewHelper = false;

    public static function jclinit(): void {
        if (self::$jci_ViewHelper) {
            return;
        }
        self::$jci_ViewHelper = true;
    }

    public function initFields_ViewHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        $this->NO_TYPE = 0;
        return $this;
    }
    public function jinit_ViewHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_Object_0();
        $this->initFields_ViewHelper();
        $this->componentInterface = \org\allbinary\logic\visual\transform\TransformFactory::getInstance_0()->getInstance_3($this->abeClientInformation, $hashMap, $pageContext);
        return $this;
    }
    public function getTypeId_0(): int {
        return $this->NO_TYPE;
    }
    public function view_0(): dynamic {
        try {
            return $this->componentInterface->view_0();
        } catch (\Throwable $jxN71911) {
            $jcN71911 = \JR::caught($jxN71911);
            if (($jcN71911 is \java\lang\Exception)) {
                $e = $jcN71911;
            $error = 'Failed to View: ';
            if (($this->componentInterface !== null)) {
                $error = (\JR::str($error) . \JR::s(\JR::getClass($this->componentInterface)->getName_0()));
            } else {
                $error = (\JR::str($error) . 'Unknown');
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71911;
            }
        }
    }
    public function toXmlDoc_0(): dynamic {
        try {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Hmm: ' . \JR::str($this->componentInterface->getTransformDocumentInterface_0()->getDoc_0()))));
        } catch (\Throwable $jxN72271) {
            $jcN72271 = \JR::caught($jxN72271);
            if (($jcN72271 is \java\lang\Exception)) {
                $e = $jcN72271;
            $error = 'Failed to View: ';
            if (($this->componentInterface !== null)) {
                $error = (\JR::str($error) . \JR::s(\JR::getClass($this->componentInterface)->getName_0()));
            } else {
                $error = (\JR::str($error) . 'Unknown');
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72271;
            }
        }
    }
    public function getViewObject_0(): dynamic {
        return $this->componentInterface;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return $this->componentInterface->getTransformInfoInterface_0();
    }
    public function getTransformDocumentInterface_0(): dynamic {
        return null;
    }
    public function setTransformDocumentInterface_1(dynamic $viewDocumentInterface): void {
        return;
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewHelper(): void {
    \taghelpers\ViewHelper::jclinit();
}

