package control.gp
{
   import cfg.staticCFG;
   import control.prompt.message.AbsPromptMessage;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class NoGlodPromptMsg extends AbsPromptMessage
   {
      
      private var m_contianType:int = 1;
      
      public function NoGlodPromptMsg()
      {
         super();
         m_type = 1;
      }
      
      override public function get isModal() : Boolean
      {
         return true;
      }
      
      override public function get title() : String
      {
         return "开通GP";
      }
      
      override public function get yesLabel() : String
      {
         return "现在就去";
      }
      
      public function setContentType(param1:int) : void
      {
         m_contianType = param1;
      }
      
      override public function get content() : String
      {
         if(m_contianType == 1)
         {
            return "你的元宝不足，快去充值吧";
         }
         return "你还没开通GP，快去充值吧";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         super.onYes();
         var _loc2_:String = "http://pay.4399.com/?gamename=sjsj&gameserver=S1&username=" + staticCFG.userName;
         navigateToURL(new URLRequest(_loc2_),"_blank");
      }
   }
}

