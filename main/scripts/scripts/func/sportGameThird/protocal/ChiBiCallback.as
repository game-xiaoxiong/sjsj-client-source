package func.sportGameThird.protocal
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.rewardBubble.RewardBubbleControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportChiBiData;
   import func.sportGameThird.data.SportGameChibiConfigData;
   import func.sportGameThird.data.SportGameChibiConfigDataItem;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class ChiBiCallback
   {
      
      public function ChiBiCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5561,receive_campaign_data);
         Gateway.register(5565,onRetST_CAMPAIGN_SET_SOUL);
         Gateway.register(5563,onRetCampainReward);
         Gateway.register(5566,onFailCampain);
      }
      
      private static function onFailCampain(param1:ByteArray) : void
      {
         SportGameThirdControl.getInstance().dataChiBi.allDead();
      }
      
      private static function receive_campaign_data(param1:ByteArray) : void
      {
         var _loc10_:int = 0;
         var _loc4_:String = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc2_:SportChiBiData = SportGameThirdControl.getInstance().dataChiBi;
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"cur_soul_"));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"curr_hp_per_"));
         var _loc15_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"soul_cnt"));
         var _loc13_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc15_)
         {
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1,"soul_list_[i]");
            _loc13_.push(_loc4_);
            _loc10_++;
         }
         var _loc9_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"count"));
         var _loc14_:Dictionary = new Dictionary();
         _loc11_ = 0;
         while(_loc11_ < _loc9_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"passId"));
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"status_"));
            _loc12_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"clear_index_"));
            _loc14_[_loc8_] = _loc5_;
            _loc11_++;
         }
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1,"leftCount"));
         SportGameThirdControl.getInstance()._leftCount = _loc6_;
         _loc2_.curSoulIndex = _loc7_;
         _loc2_.curSoulHP = _loc3_;
         _loc2_.fightSoulList = _loc13_;
         _loc2_.passDic = _loc14_;
         SportGameThirdControl.getInstance().updatePanel(8);
         SportGameThirdControl.getInstance().updatePanel(10);
         SportGameThirdControl.getInstance().updateChiBiPanel();
      }
      
      private static function onRetST_CAMPAIGN_SET_SOUL(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               SportGameThirdControl.getInstance().closePanel(9);
               SportGameThirdControl.getInstance().openPanel(10);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂数量超过限制,或为空");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("武魂重复");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("武魂不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("不是武魂");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("非GP不能装备GP武魂");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("该物品只能用于镶嵌,不能装备");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("被镶嵌,在兵营训练中,或在探寻异宝中");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("存在已过期武魂");
         }
      }
      
      private static function onRetCampainReward(param1:ByteArray) : void
      {
         var _loc5_:SportGameChibiConfigDataItem = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc5_ = SportGameChibiConfigData.getInstance().getItemByPassId(_loc2_);
               _loc3_ = 0;
               while(_loc3_ < _loc5_.rewardList.length)
               {
                  RewardBubbleControl.getInstance().addBubble(_loc5_.rewardList[_loc3_].itemId,_loc5_.rewardList[_loc3_].curHeapNum,null,1,null,null,0,false);
                  _loc3_++;
               }
               SportGameThirdControl.getInstance().updateChiBiPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未通关");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

