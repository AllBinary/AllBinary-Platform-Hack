// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class CustomTransformInfo extends \org\allbinary\logic\visual\transform\info\TransformInfo implements \org\allbinary\logic\visual\transform\info\TransformInfoInterface {
    public static bool $jci_CustomTransformInfo = false;

    public static function jclinit(): void {
        if (self::$jci_CustomTransformInfo) {
            return;
        }
        self::$jci_CustomTransformInfo = true;
    }

    public function initFields_CustomTransformInfo(): this {
        return $this;
    }
    public function jinit_CustomTransformInfo_8(dynamic $outputTypeName, dynamic $inputOutputTypeName, dynamic $inputOutputTypeFile, dynamic $name, dynamic $objectFileName, dynamic $objectConfigFileName, dynamic $templateFileName, dynamic $dataFileName): this {
        $this->jinit_TransformInfo_0();
        $this->initFields_CustomTransformInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomTransformInfo(): void {
    \org\allbinary\logic\visual\transform\info\CustomTransformInfo::jclinit();
}

