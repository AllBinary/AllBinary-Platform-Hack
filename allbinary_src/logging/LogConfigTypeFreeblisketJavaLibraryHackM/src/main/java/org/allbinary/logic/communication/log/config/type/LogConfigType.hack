// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigType extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $name = null;
    public dynamic $description = null;
    public static bool $jci_LogConfigType = false;
    public static dynamic $availableLogConfigTypes = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigType) {
            return;
        }
        self::$jci_LogConfigType = true;
        self::$availableLogConfigTypes = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }

    public function initFields_LogConfigType(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_LogConfigType_2(dynamic $name, dynamic $description): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigType();
        $this->name = $name;
        $this->description = $description;
        self::$availableLogConfigTypes->add_1($this);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getDescription_0(): dynamic {
        return $this->description;
    }
    public function setName_1(dynamic $value): void {
        $this->name = $value;
    }
    public function setDescription_1(dynamic $value): void {
        $this->description = $value;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigType(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigType::jclinit();
}

