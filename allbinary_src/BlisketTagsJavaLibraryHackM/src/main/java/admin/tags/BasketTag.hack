// Generated Code Do Not Modify
namespace admin\tags;

class BasketTag extends \tags\CustomTagSupport {
    public dynamic $logUtil = null;
    public dynamic $command = null;
    public dynamic $storeName = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_BasketTag = false;

    public static function jclinit(): void {
        if (self::$jci_BasketTag) {
            return;
        }
        self::$jci_BasketTag = true;
    }

    public function initFields_BasketTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasketTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_BasketTag();
        return $this;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function setStoreName_1(dynamic $value): void {
        $this->storeName = $value;
    }
    public function isBasketEmpty_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketHelperFactory())->jinit_BasketHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('isBasketEmpty', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN70780) {
            $jcN70780 = \JR::caught($jxN70780);
            if (($jcN70780 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70780;
            throw \JR::t($e);
            } else if (($jcN70780 is \java\lang\Exception)) {
                $e = $jcN70780;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isBasketEmpty()', $e);
            }
            return true;
            } else {
                throw $jxN70780;
            }
        }
    }
    public function addItemToBasket_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketRequestHelperFactory())->jinit_BasketRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('addItemToBasket', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN71252) {
            $jcN71252 = \JR::caught($jxN71252);
            if (($jcN71252 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71252;
            throw \JR::t($e);
            } else if (($jcN71252 is \java\lang\Exception)) {
                $e = $jcN71252;
            $error = 'Failed to add item from Basket';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'addItemToBasket()', $e);
            }
            return false;
            } else {
                throw $jxN71252;
            }
        }
    }
    public function removeItemFromBasket_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketRequestHelperFactory())->jinit_BasketRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('removeItemFromBasket', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN71755) {
            $jcN71755 = \JR::caught($jxN71755);
            if (($jcN71755 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71755;
            throw \JR::t($e);
            } else if (($jcN71755 is \java\lang\Exception)) {
                $e = $jcN71755;
            $error = 'Failed to remove item from Basket';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removeItemFromBasket()', $e);
            }
            return false;
            } else {
                throw $jxN71755;
            }
        }
    }
    public function adjustBasket_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketRequestHelperFactory())->jinit_BasketRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('adjustBasket', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN72258) {
            $jcN72258 = \JR::caught($jxN72258);
            if (($jcN72258 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72258;
            throw \JR::t($e);
            } else if (($jcN72258 is \java\lang\Exception)) {
                $e = $jcN72258;
            $error = 'Failed to Adjust Basket';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'adjustBasket()', $e);
            }
            return false;
            } else {
                throw $jxN72258;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (($this->command !== null)) {
                $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
                $this->propertiesHashMap->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
                if ((\JS::compareTo_1($this->command, \org\allbinary\business\user\commerce\inventory\basket\BasketData::$INSERT) == 0)) {
                    if ((!$this->addItemToBasket_0())) {
                        $this->pageContext->getOut_0()->println_1('Item is not currently being sold.<p/>');
                    }
                } else if ((\JS::compareTo_1($this->command, \org\allbinary\business\user\commerce\inventory\basket\BasketData::$DELETE) == 0)) {
                    $this->removeItemFromBasket_0();
                } else if ((\JS::compareTo_1($this->command, \org\allbinary\business\user\commerce\inventory\basket\BasketData::$ADJUST) == 0)) {
                    $this->adjustBasket_0();
                } else if ((\JS::compareTo_1($this->command, \org\allbinary\business\user\commerce\inventory\basket\BasketData::$ISEMPTY) == 0)) {
                    if ($this->isBasketEmpty_0()) {
                        return $this->EVAL_BODY_INCLUDE;
                    } else {
                        return static::$SKIP_BODY;
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN72761) {
            $jcN72761 = \JR::caught($jxN72761);
            if (($jcN72761 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72761;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN72761 is \java\lang\Exception)) {
                $e = $jcN72761;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN72761;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketTag(): void {
    \admin\tags\BasketTag::jclinit();
}

