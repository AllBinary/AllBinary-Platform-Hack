// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class TitleResource extends \java\lang\Object_ {
    public static bool $jci_TitleResource = false;
    public static dynamic $RESOURCE_TITLE = '/title_sprite_100_by_100.png';

    public static function jclinit(): void {
        if (self::$jci_TitleResource) {
            return;
        }
        self::$jci_TitleResource = true;
    }

    public function initFields_TitleResource(): this {
        return $this;
    }

    public function jinit_TitleResource_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TitleResource();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleResource(): void {
    \org\allbinary\game\displayable\canvas\TitleResource::jclinit();
}

