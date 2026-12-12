package net.protocol.traveler
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.traveler.TravelerControll;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class TravelerCallback
   {
      
      public function TravelerCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5709,receiveWalkerChooseBranck);
         Gateway.register(5713,receiveExchange);
         Gateway.register(5727,receiveWalkerWashResult);
      }
      
      private static function receiveWalkerWashResult(param1:ByteArray) : void
      {
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               var _loc6_:String = _loc5_.toString();
               if("0" !== _loc6_)
               {
                  TravelerControll.instance.washWait = false;
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("洗炼失败");
               }
               else
               {
                  TravelerControll.instance.setWashData(param1,true);
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("CHANGE_TRAVELER_WASH"));
               }
               break;
            case 1:
               _loc6_ = _loc5_.toString();
               if("0" !== _loc6_)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("保存失败");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("保存洗炼属性成功");
                  TravelerControll.instance.saveWashData();
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent("CHANGE_TRAVELER_WASH"));
               }
               break;
            case 2:
               switch(_loc5_.toString())
               {
                  case "0":
                     TravelerControll.instance.setWashData(param1);
                     Global.g_LocalEvents.dispatchEvent(new LocalEvent("CHANGE_TRAVELER_WASH"));
                     break;
                  case "-1":
                     TravelerControll.instance.clearWashData(param1);
                     Global.g_LocalEvents.dispatchEvent(new LocalEvent("CHANGE_TRAVELER_WASH"));
               }
               break;
            case 3:
               _loc6_ = _loc5_.toString();
               if("0" !== _loc6_)
               {
                  TravelerControll.instance.washWait = false;
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("洗炼失败");
                  break;
               }
               TravelerControll.instance.setWashData(param1,true);
               TravelerControll.instance.clearAllLock();
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("CHANGE_TRAVELER_WASH"));
         }
      }
      
      private static function receiveWalkerChooseBranck(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("成功");
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("没武魂");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("武魂未开启行者");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("武魂已转职");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("武魂当前未达50级或已是平和者");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("转职分支ID不对");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("转职的物品不存在");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("转职物品不足");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("不在行者活动期间");
         }
      }
      
      private static function receiveWalkerShieldActive(param1:ByteArray) : void
      {
      }
      
      private static function receiveWalkerRevengeActive(param1:ByteArray) : void
      {
      }
      
      private static function receiveExchange(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("合成类型错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition(" 消耗物品不够");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition(" 背包满");
         }
      }
   }
}

