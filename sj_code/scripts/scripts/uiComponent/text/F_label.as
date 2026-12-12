package uiComponent.text
{
   import flash.text.TextField;
   
   public class F_label extends F_textBase
   {
      
      private var m_restrictNum:int = 2147483647;
      
      public function F_label(param1:TextField)
      {
         super(param1);
         this.initText();
      }
      
      public function get restrictNum() : int
      {
         return this.m_restrictNum;
      }
      
      public function set restrictNum(param1:int) : void
      {
         this.m_restrictNum = param1;
      }
      
      override public function set text(param1:String) : void
      {
         if(param1.length > this.m_restrictNum)
         {
            param1 = param1.substr(0,this.m_restrictNum);
            param1 = param1.concat("...");
         }
         super.text = param1;
      }
      
      protected function initText() : void
      {
         m_text.mouseEnabled = false;
         m_text.tabEnabled = false;
      }
   }
}

