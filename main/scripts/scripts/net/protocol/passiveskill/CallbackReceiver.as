package net.protocol.passiveskill
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.soul.passiveSkill.PassiveSkillControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1165,awakePassiveSkillData);
         Gateway.register(1167,ingestAwakePassiveSkill);
         Gateway.register(1169,speedCDTimeData);
      }
      
      public static function awakePassiveSkillData(param1:ByteArray) : void
      {
         PassiveSkillControl.getInstance().passiveSkillId = param1.readInt();
         PassiveSkillControl.getInstance().cdTime = param1.readInt();
         PassiveSkillControl.getInstance().currLvl = param1.readInt();
         PassiveSkillControl.getInstance().updatePanelData();
      }
      
      public static function ingestAwakePassiveSkill(param1:ByteArray) : void
      {
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:String = param1.readUTF();
         var _loc6_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("提升成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("材料道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("武魂不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("未达到条件");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("等待冷却时间中");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc7_);
         }
         var _loc2_:String = _loc6_ + "|" + _loc5_ + "|" + _loc4_;
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "lvl":_loc8_,
            "account":GameData.me.account,
            "soul":_loc2_,
            "server":CommonUtils.getServerDesc(),
            "result":_loc7_
         });
         ReportLogUtils.send(_loc3_,"awakePassiveSkillIngest");
      }
      
      public static function speedCDTimeData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc9_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc5_:String = param1.readUTF();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc9_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("加速成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "lvl":PassiveSkillControl.getInstance().currLvl,
                  "account":GameData.me.account,
                  "oldTime":DateManage.getInstance().getChangeTimeFormat(_loc3_),
                  "newTime":DateManage.getInstance().getChangeTimeFormat(_loc6_),
                  "itemId":_loc4_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"awakePassiveSkillSpeed");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("加速道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("当前不在冷却时间中");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("加速失败" + _loc9_);
         }
      }
   }
}

