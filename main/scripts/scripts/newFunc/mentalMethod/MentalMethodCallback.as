package newFunc.mentalMethod
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.mentalMethod.MentalMethodData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class MentalMethodCallback
   {
      
      public function MentalMethodCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9045,receiveMentalMethodInfo);
         Gateway.register(9031,receiveMentalMethodBagInfo);
         Gateway.register(9043,receiveMaterialBagInfo);
         Gateway.register(9033,receiveMentalMethodLearn);
         Gateway.register(9035,receiveMentalMethodReplace);
         Gateway.register(9037,receiveMentalMethodStrenthen);
         Gateway.register(9039,receiveMentalMethodResolve);
         Gateway.register(9041,receiveMilitaryExploit);
         Gateway.register(9052,receiveMaterialCompose);
         Gateway.register(9204,receiveMentalMethodUnEquip);
         Gateway.register(9225,receiveWenZhangSplit);
         Gateway.register(9433,receiveChangeStrenthenOneClickState);
      }
      
      private static function receiveMentalMethodInfo(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readShort();
         MentalMethodControl.getInstance().purpleProtect = _loc6_;
         MentalMethodControl.getInstance().orangeProtect = _loc3_;
         MentalMethodControl.getInstance().exploitCount = _loc4_;
         MentalMethodControl.getInstance().strenThenOneClick = _loc5_;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("updateMentalMethodData"));
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "purple":_loc6_,
            "orange":_loc3_,
            "exploit":_loc4_,
            "strenThenOneClick":_loc5_
         });
         ReportLogUtils.send(_loc2_,"mentalMethodProtect");
         MentalMethodControl.getInstance().closeShowCut();
      }
      
      private static function receiveMaterialBagInfo(param1:ByteArray) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         MentalMethodControl.getInstance().materialList = [];
         var _loc4_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = param1.readUTF();
            _loc3_ = param1.readInt();
            _loc2_ = GameData.g_propList.getProp(_loc3_);
            _loc7_ = param1.readInt();
            _loc2_.specId = _loc5_;
            _loc2_.curHeapNum = _loc7_;
            MentalMethodControl.getInstance().materialList.push(_loc2_);
            _loc6_++;
         }
         MentalMethodControl.getInstance().updateMaterialList();
         MentalMethodControl.getInstance().updateStrenthenInfo();
      }
      
      private static function receiveMentalMethodBagInfo(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc7_:String = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:Array = null;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc7_ = param1.readUTF();
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc11_ = [];
            _loc10_ = 0;
            while(_loc10_ < _loc8_)
            {
               _loc12_ = param1.readInt();
               _loc11_.push(_loc12_);
               _loc10_++;
            }
            if(_loc3_ == 1)
            {
               MentalMethodControl.getInstance().addMentalMethodData(_loc7_,_loc4_,_loc2_,_loc5_,_loc11_);
            }
            else
            {
               MentalMethodControl.getInstance().removeMentalMethod(_loc7_);
            }
            _loc9_++;
         }
      }
      
      private static function receiveMentalMethodLearn(param1:ByteArray) : void
      {
         var _loc10_:PropBaseData = null;
         var _loc11_:Array = null;
         var _loc4_:String = null;
         var _loc6_:int = 0;
         var _loc13_:String = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:Array = null;
         var _loc8_:int = 0;
         var _loc16_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         switch(_loc9_)
         {
            case 0:
               prompt("研习心法成功");
               _loc11_ = [];
               _loc4_ = "";
               _loc6_ = 0;
               while(_loc6_ < _loc12_)
               {
                  _loc13_ = param1.readUTF();
                  _loc5_ = param1.readInt();
                  _loc2_ = param1.readInt();
                  _loc14_ = param1.readInt();
                  _loc15_ = [];
                  _loc8_ = 0;
                  while(_loc8_ < _loc14_)
                  {
                     _loc16_ = param1.readInt();
                     _loc15_.push(_loc16_);
                     _loc8_++;
                  }
                  _loc10_ = GameData.g_propList.getProp(_loc5_);
                  _loc10_.quality = _loc2_;
                  _loc10_.specId = _loc13_;
                  _loc10_.mentalMethodEntryList = _loc15_;
                  _loc11_.push(_loc10_);
                  _loc4_ = _loc4_ + _loc10_.name + "|" + _loc13_ + "|" + _loc5_ + "|" + _loc2_ + ",";
                  _loc6_++;
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "result":_loc4_,
                  "militaryExploit":_loc7_,
                  "count":_loc12_
               });
               ReportLogUtils.send(_loc3_,"mentalMethodLearn");
               AchieveRewardControl.getInstance().openInfoPanel(_loc11_,null,3);
               MentalMethodControl.getInstance().updateMaterialList();
               break;
            case 1:
               prompt("军功不足");
               break;
            default:
               prompt("研习失败" + _loc9_);
         }
      }
      
      private static function receiveMentalMethodReplace(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc8_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc5_:String = param1.readUTF();
         var _loc4_:String = param1.readUTF();
         switch(_loc8_)
         {
            case 0:
               prompt("替换成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulSlot":_loc2_,
                  "soulID":_loc6_,
                  "specId":_loc4_,
                  "slot":_loc7_,
                  "oldSpecId":_loc5_
               });
               ReportLogUtils.send(_loc3_,"mentalMethodReplace");
               MentalMethodControl.getInstance().selectData = null;
               MentalMethodControl.getInstance().changeMentalMethodEquip(_loc5_,0);
               MentalMethodControl.getInstance().changeMentalMethodEquip(_loc4_,1);
               MentalMethodControl.getInstance().updateReplaceInfo();
               SoulControl.getInstance().updateSoulPanel();
               break;
            case 1:
               prompt("当前武魂未激活器灵");
               break;
            case 2:
               prompt("选择的心法不存在");
               break;
            case 3:
               prompt("选择的心法品质不能低于当前心法品质");
               break;
            default:
               prompt("替换失败" + _loc8_);
         }
      }
      
      private static function receiveMentalMethodUnEquip(param1:ByteArray) : void
      {
         var _loc7_:MentalMethodData = null;
         var _loc3_:Array = null;
         var _loc8_:int = param1.readShort();
         var _loc2_:int = param1.readShort();
         var _loc5_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         var _loc4_:String = param1.readUTF();
         switch(_loc8_)
         {
            case 0:
               prompt("拆卸成功");
               _loc7_ = MentalMethodControl.getInstance().getMentalMethodData(_loc4_);
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulSlot":_loc2_,
                  "soulID":_loc6_,
                  "specId":_loc4_,
                  "slot":_loc5_,
                  "mentalMehtodId":_loc7_.itemId,
                  "mentalMehtodQuality":_loc7_.quality
               });
               ReportLogUtils.send(_loc3_,"mentalMethodUnEquip");
               MentalMethodControl.getInstance().changeMentalMethodEquip(_loc4_,0);
               MentalMethodControl.getInstance().updateReplaceInfo();
               SoulControl.getInstance().updateSoulPanel();
               break;
            case 1:
               prompt("武魂不存在");
               break;
            case 2:
               prompt("该位置没有心法");
               break;
            case 3:
               prompt("拆卸石不足");
               break;
            default:
               prompt("拆卸失败" + _loc8_);
         }
      }
      
      private static function receiveMentalMethodStrenthen(param1:ByteArray) : void
      {
         var _loc5_:SoulSlotData = null;
         var _loc4_:Array = null;
         _loc5_ = null;
         var _loc10_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         switch(_loc10_)
         {
            case 0:
               _loc5_ = SoulModel.getInstance().getSoul(_loc3_);
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "brokenLvl":_loc6_,
                  "soulSpecId":_loc5_.ball.specId,
                  "soulSlot":_loc3_,
                  "soulID":_loc8_,
                  "slot":_loc9_,
                  "action":_loc7_,
                  "rate":_loc11_ + "%",
                  "lvl":_loc12_
               });
               if(_loc7_ == 1)
               {
                  MentalMethodControl.getInstance().playStrenthenEffect(_loc2_ == 0);
                  ReportLogUtils.send(_loc4_,"mentalMethodStrenthen");
               }
               else
               {
                  prompt("突破成功");
                  ReportLogUtils.send(_loc4_,"mentalMethodBroken");
               }
               _loc5_ = SoulModel.getInstance().getSoul(_loc3_);
               _loc5_.ball.mentalMethodLvlList[_loc9_ - 1] = _loc12_;
               _loc5_.ball.mentalMethodRateList[_loc9_ - 1] = _loc11_;
               _loc5_.ball.mentalMethodBrokenLvlList[_loc9_ - 1] = _loc6_;
               MentalMethodControl.getInstance().updateStrenthenInfo();
               SoulControl.getInstance().updateSoulPanel();
               break;
            case 1:
               prompt("铜币不足");
               MentalMethodControl.getInstance()._isUpState = false;
               break;
            case 2:
               prompt("材料道具不足");
               MentalMethodControl.getInstance()._isUpState = false;
               break;
            case 3:
               prompt("当前武魂未激活器灵");
               break;
            case 4:
               prompt("强化已达满级");
               break;
            case 5:
               prompt("需要突破才能强化");
               break;
            case 6:
               prompt("武魂等级达不到100级");
               break;
            default:
               prompt("强化失败" + _loc10_);
         }
      }
      
      private static function receiveMentalMethodResolve(param1:ByteArray) : void
      {
         var _loc7_:String = null;
         var _loc2_:MentalMethodData = null;
         var _loc4_:String = null;
         var _loc8_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ = param1.readUTF();
            _loc2_ = MentalMethodControl.getInstance().getMentalMethodData(_loc7_);
            if(_loc2_)
            {
               _loc4_ = _loc4_ + _loc7_ + "," + _loc2_.itemId + "," + _loc2_.quality + ";";
            }
            _loc8_++;
         }
         var _loc5_:int = param1.readInt();
         switch(_loc9_)
         {
            case 0:
               prompt("分解成功,返回" + _loc5_ + "军功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "getCount":_loc5_,
                  "resolveDetail":_loc4_
               });
               ReportLogUtils.send(_loc3_,"mentalMethodResolve");
               MentalMethodControl.getInstance().updateResolveInfo();
               break;
            case 1:
               prompt("选择的心法不存在");
               break;
            case 2:
               prompt("橙色品质不可分解");
               break;
            case 4:
               prompt("当天橙色心法分解次数已到达上限");
               break;
            default:
               prompt("分解失败" + _loc9_);
         }
      }
      
      private static function receiveMilitaryExploit(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc3_:String = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               prompt("讨伐成功，获得" + _loc3_ + "军功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "getCount":_loc3_,
                  "militaryExploit":_loc4_,
                  "useTime":_loc6_,
                  "warCount":_loc5_
               });
               ReportLogUtils.send(_loc2_,"militaryExploit");
               MentalMethodControl.getInstance().exploitCount = _loc6_;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("updateMentalMethodData"));
               break;
            case 1:
               prompt("银两不足");
               break;
            case 2:
               prompt("今日讨伐次数已用完");
               break;
            default:
               prompt("讨伐失败" + _loc7_);
         }
      }
      
      private static function receiveMaterialCompose(param1:ByteArray) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:String = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               _loc2_ = GameData.g_propList.getProp(_loc4_);
               prompt("合成成功，获得" + _loc5_ + "个" + _loc2_.name);
               _loc2_.curHeapNum = _loc5_;
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "getCount":_loc5_,
                  "itemId":_loc4_,
                  "itemName":_loc2_.name
               });
               ReportLogUtils.send(_loc3_,"strenthenMaterialCompose");
               AchieveRewardControl.getInstance().openOneInfoPanel(_loc2_);
               MentalMethodControl.getInstance().closeComposePanel();
               break;
            case 1:
               prompt("合成材料道具不足");
               break;
            default:
               prompt("合成失败" + _loc6_);
         }
      }
      
      private static function receiveWenZhangSplit(param1:ByteArray) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:String = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               _loc2_ = GameData.g_propList.getProp(_loc4_);
               prompt("分解成功，获得" + _loc5_ + "个" + _loc2_.name);
               _loc2_.curHeapNum = _loc5_;
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "getCount":_loc5_,
                  "itemId":_loc4_,
                  "itemName":_loc2_.name
               });
               ReportLogUtils.send(_loc3_,"strenthenWenZhangSplit");
               AchieveRewardControl.getInstance().openOneInfoPanel(_loc2_);
               MentalMethodControl.getInstance().closeWenZhangSplitPanel();
               break;
            case 1:
               prompt("分解材料数量不足");
               break;
            case 2:
               prompt("背包已满");
         }
      }
      
      private static function receiveChangeStrenthenOneClickState(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               MentalMethodControl.getInstance().updateStrenthenInfo();
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

