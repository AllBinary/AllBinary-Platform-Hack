// Generated Code Do Not Modify
namespace views\admin\storefront;

class StoreFrontComponent extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public dynamic $newStoreFrontInterface = null;
    public static bool $jci_StoreFrontComponent = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontComponent) {
            return;
        }
        self::$jci_StoreFrontComponent = true;
    }

    public function initFields_StoreFrontComponent(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontComponent_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_StoreFrontComponent();
        $this->newStoreFrontInterface = (new \org\allbinary\business\context\modules\storefront\StoreFront())->jinit_StoreFront_1($this->getPageContext_0()->getRequest_0());
        if (($this->newStoreFrontInterface->getName_0() === null)) {
            $this->newStoreFrontInterface->setName_1($this->getWeblisketSession_0()->getStoreName_0());
        }
        return $this;
    }
    public function view_0(): dynamic {
        try {
            return parent::view_0();
        } catch (\Throwable $jxN71121) {
            $jcN71121 = \JR::caught($jxN71121);
            if (($jcN71121 is \java\lang\Exception)) {
                $e = $jcN71121;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71121;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontComponent(): void {
    \views\admin\storefront\StoreFrontComponent::jclinit();
}

