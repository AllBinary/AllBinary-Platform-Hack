// Generated Code Do Not Modify
namespace views\admin\storefront;

class AddValidationStoreFrontView extends \views\business\context\HttpContextView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $newStoreFrontInterface = null;
    public static bool $jci_AddValidationStoreFrontView = false;

    public static function jclinit(): void {
        if (self::$jci_AddValidationStoreFrontView) {
            return;
        }
        self::$jci_AddValidationStoreFrontView = true;
    }

    public function initFields_AddValidationStoreFrontView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AddValidationStoreFrontView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpContextView_1($transformInfoInterface);
        $this->initFields_AddValidationStoreFrontView();
        $this->newStoreFrontInterface = (new \org\allbinary\business\context\modules\storefront\StoreFront())->jinit_StoreFront_1($this->getPageContext_0()->getRequest_0());
        if (($this->newStoreFrontInterface->getName_0() === null)) {
            $this->newStoreFrontInterface->setName_1($this->getWeblisketSession_0()->getStoreName_0());
        }
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            if ((\JR::same($this->newStoreFrontInterface->isValid_0(), false))) {
                $valid = false;
            }
            if ((\org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->newStoreFrontInterface->getName_0()) !== null)) {
                $valid = false;
            }
            if (\org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1((new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($this->getStoreViewsPath_0(), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING))->isFile_0()) {
                $valid = false;
            }
            return $valid;
        } catch (\Throwable $jxN73177) {
            $jcN73177 = \JR::caught($jxN73177);
            if (($jcN73177 is \java\lang\Exception)) {
                $e = $jcN73177;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN73177;
            }
        }
    }
    public function getStoreViewsPath_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getMainPath_0());
        $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH);
        $stringBuffer->append_1($this->newStoreFrontInterface->getName_0());
        return $stringBuffer->toString_0();
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((\JR::same($this->newStoreFrontInterface->isValid_0(), false))) {
                $stringBuffer->append_1($this->newStoreFrontInterface->validationInfo_0());
            }
            if ((\org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->newStoreFrontInterface->getName_0()) !== null)) {
                $stringBuffer->append_1('Store name already used<br/>');
            }
            if (\org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1((new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($this->getStoreViewsPath_0(), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING))->isFile_0()) {
                $stringBuffer->append_1('Store name clashes with template name<br/>');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN73971) {
            $jcN73971 = \JR::caught($jxN73971);
            if (($jcN73971 is \java\lang\Exception)) {
                $e = $jcN73971;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN73971;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function view_0(): dynamic {
        return \views\ValidationOnlyTempUtil::getInstance_0()->view_1($this);
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AddValidationStoreFrontView(): void {
    \views\admin\storefront\AddValidationStoreFrontView::jclinit();
}

