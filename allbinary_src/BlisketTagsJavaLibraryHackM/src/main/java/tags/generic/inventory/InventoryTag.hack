// Generated Code Do Not Modify
namespace tags\generic\inventory;

class InventoryTag extends \tags\StoreValidationTransformTag {
    public dynamic $logUtil = null;
    public static bool $jci_InventoryTag = false;

    public static function jclinit(): void {
        if (self::$jci_InventoryTag) {
            return;
        }
        self::$jci_InventoryTag = true;
    }

    public function initFields_InventoryTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InventoryTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_InventoryTag();
        return $this;
    }
    public function search_0(): void {
        try {
            $anyType = (new \taghelpers\InventoryHelperFactory())->jinit_InventoryHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('search', null);
            $result = $method->invoke_2($anyType, null);
            $this->pageContext->getOut_0()->print_1($result);
        } catch (\Throwable $jxN70477) {
            $jcN70477 = \JR::caught($jxN70477);
            if (($jcN70477 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70477;
            throw \JR::t($e);
            } else if (($jcN70477 is \java\lang\Exception)) {
                $e = $jcN70477;
            $error = 'Failed to search Inventory by keyword';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'search()', $e);
            }
            try {
                $this->pageContext->getOut_0()->print_1((\JR::s($error) . '<br>'));
                $this->pageContext->getOut_0()->print_1((('Exception: ' . \JR::str($e)) . '<br>'));
            } catch (\Throwable $jxN70966) {
                $jcN70966 = \JR::caught($jxN70966);
                if (($jcN70966 is \java\lang\Exception)) {
                    $e2 = $jcN70966;
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                    $this->logUtil->put_4('Exception in Exception Handling', $this, 'search()', $e);
                }
                } else {
                    throw $jxN70966;
                }
            }
            } else {
                throw $jxN70477;
            }
        }
    }
    public function viewSummary_0(): void {
        try {
            $anyType = (new \taghelpers\InventoryHelperFactory())->jinit_InventoryHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('viewSummary', null);
            $result = $method->invoke_2($anyType, null);
            $this->pageContext->getOut_0()->print_1($result);
        } catch (\Throwable $jxN71279) {
            $jcN71279 = \JR::caught($jxN71279);
            if (($jcN71279 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71279;
            throw \JR::t($e);
            } else if (($jcN71279 is \java\lang\Exception)) {
                $e = $jcN71279;
            $error = 'Failed to View Summary';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'viewSummary()', $e);
            }
            try {
                $this->pageContext->getOut_0()->print_1((\JR::s($error) . '<br>'));
                $this->pageContext->getOut_0()->print_1((('Exception: ' . \JR::str($e)) . '<br>'));
            } catch (\Throwable $jxN71768) {
                $jcN71768 = \JR::caught($jxN71768);
                if (($jcN71768 is \java\lang\Exception)) {
                    $e2 = $jcN71768;
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                    $this->logUtil->put_4('Exception in Exception Handling', $this, 'viewSummary())', $e);
                }
                } else {
                    throw $jxN71768;
                }
            }
            } else {
                throw $jxN71279;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$SEARCH) == 0)) {
                    $this->setName_1('Basic Search Inventory View');
                    $this->setObjectFile_1('views.generic.inventory.AutoSearchValidationInventoryView');
                    $this->search_0();
                    return static::$EVAL_BODY_INCLUDE;
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEWSUMMARY) == 0)) {
                    $this->setName_1('Basic Inventory View');
                    $this->setObjectFile_1('views.generic.inventory.AutoValidationInventoryView');
                    $this->viewSummary_0();
                    return static::$EVAL_BODY_INCLUDE;
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    $this->setName_1('Basic Inventory View');
                    $this->setObjectFile_1('views.generic.inventory.AutoValidationInventoryView');
                    return parent::doStartTag_0();
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN72081) {
            $jcN72081 = \JR::caught($jxN72081);
            if (($jcN72081 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72081;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN72081 is \java\lang\Exception)) {
                $e = $jcN72081;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN72081;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryTag(): void {
    \tags\generic\inventory\InventoryTag::jclinit();
}

