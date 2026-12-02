// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html;

class HtmlPostForm extends \org\allbinary\logic\visual\dhtml\html\HtmlForm {
    public static bool $jci_HtmlPostForm = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlPostForm) {
            return;
        }
        self::$jci_HtmlPostForm = true;
    }

    public function initFields_HtmlPostForm(): this {
        return $this;
    }
    public function jinit_HtmlPostForm_1(dynamic $action): this {
        $this->jinit_HtmlForm_1($action);
        $this->initFields_HtmlPostForm();
        $this->setPost_0();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlPostForm(): void {
    \org\allbinary\logic\visual\dhtml\html\HtmlPostForm::jclinit();
}

