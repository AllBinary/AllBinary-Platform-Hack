// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonResource extends \java\lang\Object_ {
    public dynamic $RESOURCE = null;
    public dynamic $HINT = null;
    public static bool $jci_TouchButtonResource = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonResource) {
            return;
        }
        self::$jci_TouchButtonResource = true;
    }

    public function initFields_TouchButtonResource(): this {
        return $this;
    }
    public function jinit_TouchButtonResource_2(dynamic $resource, dynamic $hint): this {
        $this->jinit_Object_0();
        $this->initFields_TouchButtonResource();
        $this->RESOURCE = $resource;
        $this->HINT = $hint;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonResource(): void {
    \org\allbinary\input\motion\button\TouchButtonResource::jclinit();
}

