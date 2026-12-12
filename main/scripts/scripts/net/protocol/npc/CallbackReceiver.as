package net.protocol.npc
{
   import control.HintTextControl;
   import control.QuickKeyControl;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.npc.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1044,receiveAllGoods);
      }
      
      public static function receiveAllGoods(param1:ByteArray) : void
      {
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         if(_loc4_ == 0)
         {
            if(_loc3_ == -2)
            {
               HintTextControl.getInstance().showMsgById(803);
            }
            else if(_loc3_ == -1)
            {
               PromptControl.getInstance().autoDestroyText("购买失败");
            }
            else if(_loc3_ == -4)
            {
               HintTextControl.getInstance().showMsgById(804);
            }
            else
            {
               HintTextControl.getInstance().showMsgById(802);
            }
         }
         else if(_loc3_ < 0)
         {
            if(_loc3_ == -4)
            {
               PromptControl.getInstance().autoDestroyText("该武魂带有星魂石，无法出售");
            }
            else if(_loc3_ == -5)
            {
               PromptControl.getInstance().autoDestroyText("极武魂无法出售");
            }
            else if(_loc3_ == -6)
            {
               PromptControl.getInstance().autoDestroyText("同一优+武魂同时拥有数量小于3，无法出售");
            }
            else if(_loc3_ == -7)
            {
               PromptControl.getInstance().autoDestroyText("优+武魂100级不允许出售，无法出售");
            }
            else if(_loc3_ == -8)
            {
               PromptControl.getInstance().autoDestroyText("优+武魂器灵解封后不可出售，无法出售");
            }
            else if(_loc3_ == -9)
            {
               PromptControl.getInstance().autoDestroyText("月花花武魂无法出售。 ");
            }
            else if(_loc3_ == -10)
            {
               PromptControl.getInstance().autoDestroyText("该武魂带有非本命神兵，无法出售。 ");
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("回购失败");
            }
         }
         else
         {
            HintTextControl.getInstance().showMsgById(801);
         }
         QuickKeyControl.getInstance().updatePropsCountInQuickKeys();
      }
   }
}

