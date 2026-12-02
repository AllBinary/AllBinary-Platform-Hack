// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\option;

class XmlOptionItemData extends \java\lang\Object_ {
    public static bool $jci_XmlOptionItemData = false;
    public static dynamic $XML_FILE_STATUS = 'XMLOPTIONITEM_XML_FILE_STATUS';
    public static dynamic $OPTION_XML_FILE = 'XMLOPTIONITEM_OPTION_XML_FILE';

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemData) {
            return;
        }
        self::$jci_XmlOptionItemData = true;
    }

    public function initFields_XmlOptionItemData(): this {
        return $this;
    }

    public function jinit_XmlOptionItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XmlOptionItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\option\XmlOptionItemData::jclinit();
}

