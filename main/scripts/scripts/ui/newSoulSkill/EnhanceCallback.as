package ui.newSoulSkill
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class EnhanceCallback
   {
      
      public function EnhanceCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1615,receiveLottery);
         Gateway.register(1617,receiveSave);
         Gateway.register(1619,receiveSelectBox);
         Gateway.register(1620,receiveMpCost);
      }
      
      private static function receiveLottery(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc10_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc18_:int = 0;
         var _loc3_:int = 0;
         var _loc16_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc17_:int = 0;
         var _loc19_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc2_:Array = null;
         var _loc15_:String = "";
         var _loc11_:int;
         switch(_loc11_ = param1.readShort())
         {
            case 0:
               SoulSkillControl.getInstance().m_cardIdList = [];
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("Soul_Skill_Change"));
               _loc4_ = param1.readUTF();
               _loc10_ = param1.readInt();
               _loc14_ = param1.readShort();
               _loc12_ = param1.readShort();
               _loc13_ = param1.readInt();
               _loc18_ = param1.readInt();
               _loc3_ = param1.readInt();
               _loc16_ = param1.readShort();
               _loc6_ = 0;
               while(_loc6_ < _loc16_)
               {
                  _loc7_ = param1.readShort();
                  _loc5_ = param1.readShort();
                  _loc17_ = param1.readInt();
                  _loc19_ = param1.readShort();
                  _loc8_ = param1.readShort();
                  SoulSkillControl.getInstance().m_cardIdList.push([_loc7_,_loc5_,_loc17_,_loc19_,_loc8_]);
                  _loc15_ = _loc15_ + _loc7_ + ":" + _loc5_ + "," + _loc17_ + "|";
                  _loc6_++;
               }
               _loc9_ = param1.readUTF();
               SoulSkillControl.getInstance().m_lotterySoulSlotId = _loc14_;
               SoulSkillControl.getInstance().m_lotterySoulItemUid = _loc4_;
               SoulSkillControl.getInstance().m_lotteryEnhanceSlotId = _loc12_;
               SoulSkillControl.getInstance().flipCard = 1;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc4_,
                  "_soulId":_loc10_,
                  "slotIndex":_loc12_,
                  "costItem":_loc13_,
                  "costItemCount":_loc18_,
                  "leftCount":_loc3_,
                  "lotteryInfo":_loc15_,
                  "setXingYuan":_loc9_
               });
               ReportLogUtils.send(_loc2_,"receiveSoulSkillEnhanceLottery");
               SoulSkillControl.getInstance().refresh();
               SoulSkillControl.getInstance().startAnimation();
               break;
            case 2:
               prompt("当前有高品质词条可替换");
               break;
            case 3:
               prompt("道具不足");
               break;
            case 4:
               prompt("当前有高品质词条可替换");
               break;
            case 5:
               prompt("武魂等级等于大于60级才可进行灵炼");
               break;
            case 6:
               prompt("设置心愿后才可进行灵炼");
               break;
            default:
               prompt("失败" + _loc11_);
         }
      }
      
      private static function receiveSave(param1:ByteArray) : void
      {
         var _loc10_:int = 0;
         var _loc3_:String = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               _loc10_ = param1.readShort();
               _loc3_ = param1.readUTF();
               _loc9_ = param1.readInt();
               _loc6_ = param1.readShort();
               _loc7_ = param1.readShort();
               _loc13_ = param1.readShort();
               _loc5_ = param1.readShort();
               _loc8_ = param1.readShort();
               _loc11_ = param1.readShort();
               _loc12_ = param1.readShort();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "savePosId":_loc10_,
                  "saveItemId":_loc3_,
                  "saveSoulId":_loc9_,
                  "saveSlotIndex":_loc6_,
                  "beforeId":_loc7_,
                  "beforeType":_loc13_,
                  "beforeAttr":_loc5_,
                  "afterId":_loc8_,
                  "afterType":_loc11_,
                  "afterAttr":_loc12_
               });
               ReportLogUtils.send(_loc2_,"receiveSoulSkillEnhanceSave");
               SoulSkillControl.getInstance().flipCard = 0;
               SoulSkillControl.getInstance().m_cardIdList = [];
               SoulSkillControl.getInstance().refresh();
               prompt("替换成功");
               break;
            case 1:
               prompt("传值错误,请检查");
            case 2:
               prompt("没有替换选项");
               break;
            case 3:
               prompt("无法替换成低品质的词条");
               break;
            case 4:
               prompt("当前有高品质词条可替换");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function receiveSelectBox(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               SoulSkillControl.getInstance().flipCard = 0;
               SoulSkillControl.getInstance().refresh();
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function receiveMpCost(param1:ByteArray) : void
      {
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

