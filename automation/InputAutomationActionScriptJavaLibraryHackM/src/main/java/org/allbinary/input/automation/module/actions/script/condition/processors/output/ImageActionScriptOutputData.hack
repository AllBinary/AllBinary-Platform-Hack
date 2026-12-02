// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\actions\script\condition\processors\output;

class ImageActionScriptOutputData extends \java\lang\Object_ {
    public static bool $jci_ImageActionScriptOutputData = false;
    public static dynamic $NAME = 'IMAGE_ACTION_OUTPUT_NAME';
    public static dynamic $SAVE = 'SAVE_IMAGE_ACTION_OUTPUT_NAME';
    public static dynamic $DISPLAY = 'DISPLAY_IMAGE_ACTION_OUTPUT_NAME';
    public static dynamic $TYPE = 'TYPE_IMAGE_ACTION_OUTPUT_NAME';
    public static dynamic $TYPES = 'TYPES_IMAGE_ACTION_OUTPUT_NAME';

    public static function jclinit(): void {
        if (self::$jci_ImageActionScriptOutputData) {
            return;
        }
        self::$jci_ImageActionScriptOutputData = true;
    }

    public function initFields_ImageActionScriptOutputData(): this {
        return $this;
    }
    public function jinit_ImageActionScriptOutputData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageActionScriptOutputData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageActionScriptOutputData(): void {
    \org\allbinary\input\automation\module\actions\script\condition\processors\output\ImageActionScriptOutputData::jclinit();
}

