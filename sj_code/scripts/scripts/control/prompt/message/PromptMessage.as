package control.prompt.message
{
   import control.AbsSceneManager;
   import control.prompt.IPromptMessage;
   import data.propData.PropBaseData;
   import flash.events.TextEvent;
   
   public class PromptMessage implements IPromptMessage
   {
      
      public static const YES:uint = 1;
      
      public static const YES_NO:uint = 2;
      
      public static const OK:uint = 3;
      
      public static const OK_CANCEL:uint = 4;
      
      public var m_isModal:Boolean = false;
      
      public var onYesHandler:Function;
      
      public var onNoHandler:Function;
      
      public var onOkHandler:Function;
      
      public var onCancelHandler:Function;
      
      public var onCloseHandler:Function;
      
      private var _title:String = "";
      
      private var _content:String = "";
      
      private var _type:int = 3;
      
      private var _isSingle:Boolean = true;
      
      private var _yesLabel:String = "";
      
      private var _noLabel:String = "";
      
      private var _okLabel:String = "";
      
      private var _cancelLabel:String = "";
      
      private var m_layer:int = AbsSceneManager.LAYER_UI;
      
      public function PromptMessage()
      {
         super();
      }
      
      public function isSwitchClose() : Boolean
      {
         return false;
      }
      
      public function get title() : String
      {
         return this._title;
      }
      
      public function set title(param1:String) : void
      {
         this._title = param1;
      }
      
      public function get content() : String
      {
         return this._content;
      }
      
      public function set content(param1:String) : void
      {
         this._content = param1;
      }
      
      public function get tipContent() : String
      {
         return "";
      }
      
      public function get propList() : Array
      {
         return [];
      }
      
      public function get width() : int
      {
         return 310;
      }
      
      public function pustProp(param1:PropBaseData, param2:Boolean = true) : void
      {
      }
      
      public function onCheckBox(param1:Boolean) : void
      {
      }
      
      public function get checkLabel() : String
      {
         return "";
      }
      
      public function set checkLabel(param1:String) : void
      {
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function set type(param1:int) : void
      {
         this._type = param1;
      }
      
      public function get isSingle() : Boolean
      {
         return this._isSingle;
      }
      
      public function set isSingle(param1:Boolean) : void
      {
         this._isSingle = param1;
      }
      
      public function get layer() : int
      {
         return this.m_layer;
      }
      
      public function get yesLabel() : String
      {
         return this._yesLabel;
      }
      
      public function set yesLabel(param1:String) : void
      {
         this._yesLabel = param1;
      }
      
      public function get noLabel() : String
      {
         return this._noLabel;
      }
      
      public function set noLabel(param1:String) : void
      {
         this._noLabel = param1;
      }
      
      public function get okLabel() : String
      {
         return this._okLabel;
      }
      
      public function set okLabel(param1:String) : void
      {
         this._okLabel = param1;
      }
      
      public function get cancelLabel() : String
      {
         return this._cancelLabel;
      }
      
      public function set cancelLabel(param1:String) : void
      {
         this._cancelLabel = param1;
      }
      
      public function onYes(param1:Object = null) : void
      {
         if(this.onYesHandler != null)
         {
            this.onYesHandler(param1);
         }
      }
      
      public function onNo() : void
      {
         if(this.onNoHandler != null)
         {
            this.onNoHandler();
         }
      }
      
      public function onOk(param1:Object = null) : void
      {
         if(this.onOkHandler != null)
         {
            this.onOkHandler(param1);
         }
      }
      
      public function onCancel() : void
      {
         if(this.onCancelHandler != null)
         {
            this.onCancelHandler();
         }
      }
      
      public function onClose() : void
      {
         if(this.onCloseHandler != null)
         {
            this.onCloseHandler();
         }
      }
      
      public function linkHandler(param1:TextEvent) : void
      {
      }
      
      public function set isModal(param1:Boolean) : void
      {
         this.m_isModal = param1;
      }
      
      public function get isModal() : Boolean
      {
         return this.m_isModal;
      }
      
      public function get x() : Number
      {
         return 0;
      }
      
      public function get y() : Number
      {
         return 0;
      }
   }
}

