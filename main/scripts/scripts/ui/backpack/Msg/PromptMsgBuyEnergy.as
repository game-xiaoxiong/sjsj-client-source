package ui.backpack.Msg
{
   import ui.activity.PromptMsgCanCallBack;
   
   public class PromptMsgBuyEnergy extends PromptMsgCanCallBack
   {
      
      private var m_callBack:Function;
      
      public function PromptMsgBuyEnergy(param1:String, param2:String, param3:uint, param4:Function)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function get type() : int
      {
         return 4;
      }
      
      override public function get okLabel() : String
      {
         return "购买";
      }
      
      override public function get cancelLabel() : String
      {
         return "取消";
      }
   }
}

