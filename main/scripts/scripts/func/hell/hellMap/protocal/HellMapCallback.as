package func.hell.hellMap.protocal
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMission.data.HellMissionConfig;
   import func.hell.hellMission.data.HellMissionData;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class HellMapCallback
   {
      
      public function HellMapCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8632,onRetST_HELL_MAP_SUGGEST_CAMP);
         Gateway.register(8634,onRetST_HELL_MAP_SELECT_CAMP);
         Gateway.register(8636,onRetST_HELL_MAP_GET_TASK);
         Gateway.register(8638,onRetST_HELL_MAP_REFRESH_TASK);
         Gateway.register(8640,onRetST_HELL_MAP_GET_COND_REWARD);
         Gateway.register(8642,onRetST_HELL_MAP_EXCHANGE);
         Gateway.register(8644,onRetREPUTATION_REWARD);
         Gateway.register(8630,receive_hell_map_data);
      }
      
      private static function receive_hell_map_data(param1:ByteArray) : void
      {
         var _loc12_:HellMissionData = null;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc19_:int = 0;
         var _loc17_:int = 0;
         var _loc15_:int = 0;
         var _loc20_:Array = null;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc19_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc12_ = HellMissionConfig.getInstanc().getMission(_loc11_);
            if(_loc12_)
            {
               _loc12_.subCond.state = _loc19_;
               if(_loc19_ == 1)
               {
                  _loc12_.subCond.progress = _loc12_.subCond.totalProgress;
               }
               else
               {
                  _loc12_.subCond.progress = _loc17_;
               }
               _loc12_.rewardStatus = 0;
               _loc10_.push(_loc12_);
            }
            else
            {
               _loc10_.push(null);
            }
            _loc4_++;
         }
         var _loc6_:int = 0;
         var _loc16_:Array = [];
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc15_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc12_ = HellMissionConfig.getInstanc().getMission(_loc15_);
            if(_loc12_)
            {
               _loc12_.index = _loc6_ + 1;
            }
            _loc16_.push(_loc12_);
            _loc6_++;
         }
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc14_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = ByteArrayUtilsForRead.readInt(param1) + 1804;
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc20_ = [];
            _loc20_[0] = ByteArrayUtilsForRead.readInt(param1);
            _loc20_[1] = ByteArrayUtilsForRead.readInt(param1);
            _loc9_.push(_loc20_);
            _loc6_++;
         }
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc7_ > 0 && _loc3_ == 0)
         {
            SpecialRewardControl.getInstance().updateCount(30,1);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(30,0);
         }
         HellMapControl.getInstance().receive_MainData(_loc7_,_loc18_,_loc5_,_loc10_,_loc16_,_loc13_,_loc14_,_loc8_,_loc3_,_loc9_);
      }
      
      private static function onRetST_HELL_MAP_SUGGEST_CAMP(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-1":
               PromptControl.getInstance().autoDestroyText("你还没有通过冥界大门的剧情副本");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("已经有推荐的阵营了");
         }
         if(_loc2_ > 0)
         {
            PromptControl.getInstance().debugText("获取建议阵营:" + _loc2_);
            HellMapControl.getInstance().testTest();
         }
      }
      
      private static function onRetST_HELL_MAP_SELECT_CAMP(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().debugText("现在不能换阵营");
               break;
            case 1:
               PromptControl.getInstance().debugText("加入阵营失败");
               break;
            case 2:
               PromptControl.getInstance().debugText("未通过测试");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("所选阵营不正确");
         }
         if(_loc2_ > 0)
         {
            PromptControl.getInstance().debugText("成功选择了阵营:" + _loc2_);
            HellMapControl.getInstance().receive_SelectCamp(_loc2_);
         }
      }
      
      private static function onRetST_HELL_MAP_GET_TASK(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -14)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("当日任务数已满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任务栏已满");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("任务已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("任务不存在");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("放弃任务失败");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
      
      private static function onRetST_HELL_MAP_REFRESH_TASK(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("完成任务数已达上限");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("刷新成功");
         }
      }
      
      private static function onRetST_HELL_MAP_GET_COND_REWARD(param1:ByteArray) : void
      {
         var _loc3_:HellMissionData = null;
         var _loc2_:PackRewardConfigDataItem = null;
         var _loc6_:String = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc5_ > 0)
         {
            _loc3_ = HellMissionConfig.getInstanc().getMission(_loc5_);
            _loc2_ = PackRewardConfigData.getInstance().getItem(_loc3_.rewardId);
            _loc6_ = "获得：功勋+" + _loc3_.reputation;
            for each(var _loc4_:PropBaseData in _loc2_.rawList)
            {
               if(_loc4_)
               {
                  _loc6_ += "，" + _loc4_.name + "+" + _loc4_.curHeapNum;
               }
            }
            PromptControl.getInstance().autoDestroyTextAtMousePosition(_loc6_);
         }
         else
         {
            switch(_loc5_ - -3)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("背包满");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("任务未完成");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("没有该任务");
            }
         }
      }
      
      private static function onRetREPUTATION_REWARD(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("无等级奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取成功");
               HellMapControl.getInstance().receive_reputation_reward();
         }
      }
      
      private static function onRetST_HELL_MAP_EXCHANGE(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -6)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满或获得数量达到上限");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换币不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已兑换，不能再兑换了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("声望等级不够");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("你所在的阵营不能兑换该物品");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("该兑换物不存在");
               break;
            case 6:
               HellMapControl.getInstance().updateCurPage();
               PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换成功");
         }
      }
   }
}

