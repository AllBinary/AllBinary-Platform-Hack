// Generated Code Do Not Modify
namespace views\admin\user;

class UsersView extends \views\business\context\HttpContextView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $userVector = null;
    public static bool $jci_UsersView = false;

    public static function jclinit(): void {
        if (self::$jci_UsersView) {
            return;
        }
        self::$jci_UsersView = true;
    }

    public function initFields_UsersView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UsersView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpContextView_1($transformInfoInterface);
        $this->initFields_UsersView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $usersNode = $document->createElement_1(\org\allbinary\business\user\UsersData::$NAME);
            $size = $this->userVector->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $userInterface = $this->userVector->get_1($index);
                if (($userInterface !== null)) {
                    $node = (new \org\allbinary\business\user\UserDomNode())->jinit_UserDomNode_1($userInterface)->toXmlNode_1($document);
                    $usersNode->appendChild_1($node);
                } else {
                    $this->logUtil->putF_3('UserHelper', $this, 'toXmlNode');
                }
            }
            return $usersNode;
        } catch (\Throwable $jxN73378) {
            $jcN73378 = \JR::caught($jxN73378);
            if (($jcN73378 is \java\lang\Exception)) {
                $e = $jcN73378;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            return null;
            } else {
                throw $jxN73378;
            }
        }
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN74089) {
            $jcN74089 = \JR::caught($jxN74089);
            if (($jcN74089 is \java\lang\Exception)) {
                $e = $jcN74089;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN74089;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UsersView(): void {
    \views\admin\user\UsersView::jclinit();
}

