package control.prompt.message
{
   import control.AbsSceneManager;
   import control.prompt.IPromptMessage;
   import data.propData.PropBaseData;
   import flash.events.TextEvent;
   
   public class AbsPromptMessage implements IPromptMessage
   {
      
      protected var m_type:int = 1;
      
      protected var m_msg:String = "";
      
      protected var m_title:String = "";
      
      protected var m_tips:String = "";
      
      protected var m_btnlab:Array;
      
      protected var m_yesLabel:String = "";
      
      protected var m_noLabel:String = "";
      
      protected var m_checkLabel:String = "";
      
      protected var m_propList:Array;
      
      protected var m_isSingle:Boolean = true;
      
      protected var m_yesCallBack:Function;
      
      protected var m_noCallBack:Function;
      
      protected var m_boxCallBack:Function;
      
      protected var m_width:int = 310;
      
      protected var m_isModal:Boolean = false;
      
      protected var m_layer:int = AbsSceneManager.LAYER_TOP;
      
      public function AbsPromptMessage()
      {
         super();
      }
      
      public function isSwitchClose() : Boolean
      {
         return false;
      }
      
      public function get isSingle() : Boolean
      {
         return this.m_isSingle;
      }
      
      public function set isSingle(param1:Boolean) : void
      {
         this.m_isSingle = param1;
      }
      
      public function set isModal(param1:Boolean) : void
      {
         this.m_isModal = param1;
      }
      
      public function get propList() : Array
      {
         return this.m_propList;
      }
      
      public function pustProp(param1:PropBaseData, param2:Boolean = true) : void
      {
         if(!this.m_propList)
         {
            this.m_propList = new Array();
         }
         param1.enabled = param2;
         this.m_propList.push(param1);
      }
      
      public function set content(param1:String) : void
      {
         this.m_msg = param1;
      }
      
      public function get checkLabel() : String
      {
         return this.m_checkLabel;
      }
      
      public function set checkLabel(param1:String) : void
      {
         this.m_checkLabel = param1;
      }
      
      public function get width() : int
      {
         return this.m_width;
      }
      
      public function set width(param1:int) : void
      {
         this.m_width = param1;
      }
      
      public function set yesLabel(param1:String) : void
      {
         this.m_yesLabel = param1;
      }
      
      public function set noLabel(param1:String) : void
      {
         this.m_noLabel = param1;
      }
      
      public function set title(param1:String) : void
      {
         this.m_title = param1;
      }
      
      public function set yesCallBack(param1:Function) : void
      {
         this.m_yesCallBack = param1;
      }
      
      public function set checkBoxCallBack(param1:Function) : void
      {
         this.m_boxCallBack = param1;
      }
      
      public function set noCallBack(param1:Function) : void
      {
         this.m_noCallBack = param1;
      }
      
      public function set promptType(param1:int) : void
      {
         this.m_type = param1;
      }
      
      public function get isModal() : Boolean
      {
         return this.m_isModal;
      }
      
      public function get layer() : int
      {
         return this.m_layer;
      }
      
      public function get title() : String
      {
         return this.m_title;
      }
      
      public function get content() : String
      {
         return this.m_msg;
      }
      
      public function get tipContent() : String
      {
         return this.m_tips;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get yesLabel() : String
      {
         return this.m_yesLabel;
      }
      
      public function get noLabel() : String
      {
         return this.m_noLabel;
      }
      
      public function get okLabel() : String
      {
         return "";
      }
      
      public function get cancelLabel() : String
      {
         return "";
      }
      
      public function onCheckBox(param1:Boolean) : void
      {
         this.notFoundHandler("onCheck");
      }
      
      public function onYes(param1:Object = null) : void
      {
         this.notFoundHandler("onYes");
      }
      
      public function onNo() : void
      {
         this.notFoundHandler("onNo");
      }
      
      public function onOk(param1:Object = null) : void
      {
         this.notFoundHandler("onOk");
      }
      
      public function onCancel() : void
      {
         this.notFoundHandler("onCancel");
      }
      
      public function onClose() : void
      {
         this.notFoundHandler("onClose");
      }
      
      public function linkHandler(param1:TextEvent) : void
      {
         this.notFoundHandler("link");
      }
      
      private function notFoundHandler(param1:String) : void
      {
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

