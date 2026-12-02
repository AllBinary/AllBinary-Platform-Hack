// Generated Code Do Not Modify
namespace org\allbinary\business\user;

class UserDomNode extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $dataMappingInterface = null;
    public static bool $jci_UserDomNode = false;

    public static function jclinit(): void {
        if (self::$jci_UserDomNode) {
            return;
        }
        self::$jci_UserDomNode = true;
    }

    public function initFields_UserDomNode(): this {
        return $this;
    }
    public function jinit_UserDomNode_1(dynamic $dataMappingInterface): this {
        $this->jinit_Object_0();
        $this->initFields_UserDomNode();
        $this->dataMappingInterface = $dataMappingInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $hashMap = $this->dataMappingInterface->toHashMap_0();
        $hashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED, $EMPTY_STRING);
        $hashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ENCRYPTION, $EMPTY_STRING);
        $hashMap->put_2(\org\allbinary\business\user\UserData::$PASSWORD, $EMPTY_STRING);
        return \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\UserData::$NAME, $hashMap);
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function view_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserDomNode(): void {
    \org\allbinary\business\user\UserDomNode::jclinit();
}

