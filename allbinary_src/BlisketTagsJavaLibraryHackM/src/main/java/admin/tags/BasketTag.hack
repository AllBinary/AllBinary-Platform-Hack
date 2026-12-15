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
        } catch (\Throwable $jxN70841) {
            $jcN70841 = \JR::caught($jxN70841);
            if (($jcN70841 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70841;
            throw \JR::t($e);
            } else if (($jcN70841 is \java\lang\Exception)) {
                $e = $jcN70841;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isBasketEmpty()', $e);
            }
            return true;
            } else {
                throw $jxN70841;
            }
        }
    }
    public function addItemToBasket_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketRequestHelperFactory())->jinit_BasketRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('addItemToBasket', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN71313) {
            $jcN71313 = \JR::caught($jxN71313);
            if (($jcN71313 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71313;
            throw \JR::t($e);
            } else if (($jcN71313 is \java\lang\Exception)) {
                $e = $jcN71313;
            $error = 'Failed to add item from Basket';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'addItemToBasket()', $e);
            }
            return false;
            } else {
                throw $jxN71313;
            }
        }
    }
    public function removeItemFromBasket_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketRequestHelperFactory())->jinit_BasketRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('removeItemFromBasket', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN71816) {
            $jcN71816 = \JR::caught($jxN71816);
            if (($jcN71816 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71816;
            throw \JR::t($e);
            } else if (($jcN71816 is \java\lang\Exception)) {
                $e = $jcN71816;
            $error = 'Failed to remove item from Basket';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'removeItemFromBasket()', $e);
            }
            return false;
            } else {
                throw $jxN71816;
            }
        }
    }
    public function adjustBasket_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\BasketRequestHelperFactory())->jinit_BasketRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('adjustBasket', null);
            $emptyBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($emptyBoolean);
        } catch (\Throwable $jxN72319) {
            $jcN72319 = \JR::caught($jxN72319);
            if (($jcN72319 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72319;
            throw \JR::t($e);
            } else if (($jcN72319 is \java\lang\Exception)) {
                $e = $jcN72319;
            $error = 'Failed to Adjust Basket';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'adjustBasket()', $e);
            }
            return false;
            } else {
                throw $jxN72319;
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
        } catch (\Throwable $jxN72822) {
            $jcN72822 = \JR::caught($jxN72822);
            if (($jcN72822 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72822;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN72822 is \java\lang\Exception)) {
                $e = $jcN72822;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN72822;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketTag(): void {
    \admin\tags\BasketTag::jclinit();
}

