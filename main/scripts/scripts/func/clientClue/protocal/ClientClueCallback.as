package func.clientClue.protocal
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.clientClue.ClientClueControl;
   import func.clientClue.ClientClueData;
   import func.weddingSnow.WeddingSnowControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class ClientClueCallback
   {
      
      public function ClientClueCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8732,receive_clue_data);
         Gateway.register(8734,receive_clue_find_ret);
         Gateway.register(8772,onRetST_CLUE_NEXT_STEP);
         Gateway.register(8736,onRetST_CLUE_REWARD);
      }
      
      private static function onRetST_CLUE_REWARD(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领奖成功");
               ClientClueControl.getInstance().openResultPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未完成或已领奖");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onRetST_CLUE_NEXT_STEP(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功找到所有物品");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经超过每日最大次数");
         }
      }
      
      private static function receive_clue_data(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:Array = [];
         var _loc9_:Array = [];
         var _loc2_:Array = [];
         var _loc3_:Dictionary = new Dictionary();
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_[_loc5_] = _loc11_;
            _loc10_.push({
               "id":_loc5_,
               "step":_loc11_
            });
            if(_loc11_ != -1)
            {
               _loc9_.push({
                  "id":_loc5_,
                  "step":_loc11_
               });
            }
            else
            {
               _loc2_.push({
                  "id":_loc5_,
                  "step":_loc11_
               });
            }
            _loc8_++;
         }
         var _loc4_:ClientClueData = ClientClueControl.getInstance().funcData;
         _loc4_.allClueStatus = _loc10_;
         _loc4_.showClueStatus = _loc9_;
         _loc4_.finishClueStatus = _loc2_;
         _loc4_.find_cnt = _loc6_;
         _loc4_.clueStatusDic = _loc3_;
         ClientClueControl.getInstance().updateOuterSubUI(1);
         WeddingSnowControl.getInstance().updatePanel(10);
      }
      
      private static function receive_clue_find_ret(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("获得线索，点击查看");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经超过每日最大次数");
         }
      }
   }
}

