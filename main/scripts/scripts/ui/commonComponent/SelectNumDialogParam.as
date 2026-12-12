package ui.commonComponent
{
   import ui.prompt.PromptControl;
   
   public class SelectNumDialogParam
   {
      
      private var m_maxLimit:int;
      
      private var m_perNum:Number;
      
      private var m_title:String;
      
      private var m_content:String;
      
      private var m_tip:String;
      
      private var m_okCallback:Function;
      
      private var m_cancleCallback:Function;
      
      private var m_resType:int;
      
      private var m_okLabel:String;
      
      private var m_cancelLabel:String;
      
      private var m_isCheckBag:Boolean = true;
      
      private var m_strIsNotNum:String = "";
      
      private var m_mainType:int;
      
      private var m_strNeed:String = "共需要:";
      
      private var m_isCheck:Boolean = true;
      
      public function SelectNumDialogParam()
      {
         super();
         m_maxLimit = 10000;
         m_perNum = 1;
         m_title = "可以选择数量的对话框";
         m_content = "这里填入内容";
         m_tip = "这里填入提示";
         m_okCallback = okDefault;
         m_cancleCallback = cancleDefault;
         m_resType = 28;
         m_okLabel = "确定";
         m_cancelLabel = "取消";
      }
      
      public function get resType() : int
      {
         return m_resType;
      }
      
      public function set resType(param1:int) : void
      {
         m_resType = param1;
      }
      
      public function get cancleCallback() : Function
      {
         return m_cancleCallback;
      }
      
      public function set cancleCallback(param1:Function) : void
      {
         m_cancleCallback = param1;
      }
      
      public function get okCallback() : Function
      {
         return m_okCallback;
      }
      
      public function set okCallback(param1:Function) : void
      {
         m_okCallback = param1;
      }
      
      public function get tip() : String
      {
         return m_tip;
      }
      
      public function set tip(param1:String) : void
      {
         m_tip = param1;
      }
      
      public function get content() : String
      {
         return m_content;
      }
      
      public function set content(param1:String) : void
      {
         m_content = param1;
      }
      
      public function get title() : String
      {
         return m_title;
      }
      
      public function set title(param1:String) : void
      {
         m_title = param1;
      }
      
      public function get perNum() : Number
      {
         return m_perNum;
      }
      
      public function set perNum(param1:Number) : void
      {
         m_perNum = param1;
      }
      
      public function get maxLimit() : int
      {
         return m_maxLimit;
      }
      
      public function set maxLimit(param1:int) : void
      {
         m_maxLimit = param1;
      }
      
      private function cancleDefault() : void
      {
         PromptControl.getInstance().debugText("点击了取消");
      }
      
      private function okDefault() : void
      {
         PromptControl.getInstance().debugText("点击了确定");
      }
      
      public function get isCheckBag() : Boolean
      {
         return m_isCheckBag;
      }
      
      public function set isCheckBag(param1:Boolean) : void
      {
         m_isCheckBag = param1;
      }
      
      public function get strIsNotNum() : String
      {
         return m_strIsNotNum;
      }
      
      public function set strIsNotNum(param1:String) : void
      {
         m_strIsNotNum = param1;
      }
      
      public function get mainType() : int
      {
         return m_mainType;
      }
      
      public function set mainType(param1:int) : void
      {
         m_mainType = param1;
      }
      
      public function get strNeed() : String
      {
         return m_strNeed;
      }
      
      public function set strNeed(param1:String) : void
      {
         m_strNeed = param1;
      }
      
      public function get isCheck() : Boolean
      {
         return m_isCheck;
      }
      
      public function set isCheck(param1:Boolean) : void
      {
         m_isCheck = param1;
      }
   }
}

