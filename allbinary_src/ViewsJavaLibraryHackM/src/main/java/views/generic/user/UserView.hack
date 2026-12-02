// Generated Code Do Not Modify
namespace views\generic\user;

class UserView extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public dynamic $user = null;
    public static bool $jci_UserView = false;

    public static function jclinit(): void {
        if (self::$jci_UserView) {
            return;
        }
        self::$jci_UserView = true;
    }

    public function initFields_UserView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UserView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_UserView();
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1((new \org\allbinary\business\user\UserDomNode())->jinit_UserDomNode_1($this->user));
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN70266) {
            $jcN70266 = \JR::caught($jxN70266);
            if (($jcN70266 is \java\lang\Exception)) {
                $e = $jcN70266;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70266;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UserView(): void {
    \views\generic\user\UserView::jclinit();
}

