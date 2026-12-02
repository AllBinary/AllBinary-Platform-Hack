// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\media;

class MediaData extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $type = null;
    public dynamic $extension = null;
    public static bool $jci_MediaData = false;
    public static dynamic $hashMap = null;

    public static function jclinit(): void {
        if (self::$jci_MediaData) {
            return;
        }
        self::$jci_MediaData = true;
        self::$hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
    }

    public function initFields_MediaData(): this {
        return $this;
    }
    public function jinit_MediaData_1(dynamic $a_Name): this {
        $this->jinit_Object_0();
        $this->initFields_MediaData();
        $this->name = $a_Name;
        $this->extension = ('.' . \JR::s($this->name));
        $this->type = \org\allbinary\logic\visual\media\MediaTypeData::getInstance_0()->NOT_RESIZABLE_MEDIA;
        self::$hashMap->put_2($a_Name, $this);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getType_0(): dynamic {
        return $this->type;
    }
    public function getExtension_0(): dynamic {
        return $this->extension;
    }
    public function isConvertableTo_1(dynamic $mediaData): bool {
        if (((\JR::same($this, \org\allbinary\logic\visual\media\MediaDataFactory::getInstance_0()->GIF)) && (\JR::same($mediaData, \org\allbinary\logic\visual\media\MediaDataFactory::getInstance_0()->JPG)))) {
            return true;
        }
        return false;
    }
    public function toString_0(): dynamic {
        return $this->getName_0();
    }
    public static function get_1(dynamic $a_Name): dynamic {
        $mediaData = self::$hashMap->get_1($a_Name);
        if (($mediaData !== null)) {
            return $mediaData;
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Such MediaData'));
        }
    }
    public static function getDefault_0(): dynamic {
        return \org\allbinary\logic\visual\media\MediaDataFactory::getInstance_0()->JPG;
    }
    public static function toHashMap_0(): dynamic {
        return self::$hashMap;
    }
}

<<__DynamicallyCallable>>
function jclinit_MediaData(): void {
    \org\allbinary\logic\visual\media\MediaData::jclinit();
}

