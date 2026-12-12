package net.protocol.orbment
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.gp.GPControl;
   import control.pass.PassControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import func.delayMsg.DelayMsgControl;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentGainControl;
   import func.orbment.OrbmentModule;
   import func.orbmentTask.OrbmentTaskConfig;
   import func.orbmentTask.OrbmentTaskModule;
   import net.Gateway;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.ByteArrayUtilsForRead;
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
         Gateway.register(1055,onUpdateOrbmentBag);
         Gateway.register(1057,onUpdateOrbmentReward);
         Gateway.register(1059,onUpdateOrbmentSynth);
         Gateway.register(8220,onUpdateOrbmentTask);
         Gateway.register(8222,onGetOrbmentTaskReward);
         Gateway.register(8224,onGetEnterOrbmentTaskResult);
         Gateway.register(5682,onGetSoulOrbmentInfo);
         Gateway.register(5684,onGetSoulOrbmentUpgrade);
         Gateway.register(5686,onGetSoulOrbmentSetItem);
         Gateway.register(5690,onGetSoulOrbmentStoneRecord);
         Gateway.register(5688,onSoulOrbmentActiveSkillResult);
         Gateway.register(5694,onSoulOrbmentGuide);
         Gateway.register(1161,onSoulOrbmentResolve);
         Gateway.register(5801,onSoulOrbmentSkillWakeUp);
         Gateway.register(30629,onSoulOrbmentSkillBack);
      }
      
      public static function onSoulOrbmentGuide(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("收到星魂引导信息");
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         OrbmentModule.Orbment_Guide = _loc2_;
      }
      
      public static function onUpdateOrbmentBag(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         PromptControl.getInstance().debugText("收到星魂碎片数量更新");
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         OrbmentModule.Orbment__resolveTimes = _loc2_;
         var _loc5_:int = getTimer();
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            OrbmentModule.getInstance().receiveNewData(_loc3_,_loc7_);
            _loc6_++;
         }
         OrbmentModule.getInstance().recheckItemCountArr();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("ORBMENT_CHANGED"));
      }
      
      public static function onUpdateOrbmentReward(param1:ByteArray) : void
      {
         var _count:int;
         var _itemId:int;
         var _itemNum:int;
         var _show:Boolean;
         var _logData:Array;
         var i:int;
         var tem:int;
         var _passId:int;
         var msg:ByteArray = param1;
         var showGainOrbment:* = function():void
         {
            if(_show)
            {
               OrbmentGainControl.getInstance().openPanel();
            }
         };
         PromptControl.getInstance().debugText("收到获取星魂碎片信息");
         _count = int(ByteArrayUtilsForRead.readInt(msg));
         OrbmentGainControl.getInstance().initData();
         _logData = [];
         i = 0;
         while(i < _count)
         {
            _itemId = int(ByteArrayUtilsForRead.readInt(msg));
            _itemNum = int(ByteArrayUtilsForRead.readInt(msg));
            OrbmentGainControl.getInstance().setData(_itemId,_itemNum);
            if(_itemNum > 0)
            {
               _show = true;
               _logData.push([_itemId,_itemNum]);
            }
            i = i + 1;
         }
         if(staticCFG.currentFightArea == 0)
         {
            DelayMsgControl.getInstance().pushOutSceneDelayCallBack(showGainOrbment);
         }
         else
         {
            tem = int(GameData.g_fromSceneToHere);
            if(tem > 60100 && tem <= 60100 + 70)
            {
               PromptControl.getInstance().debugText("弹奖励框");
            }
            else
            {
               _passId = int(PassControl.getInstance().cachePassData.id);
               if(_passId % 10 != 1 || OrbmentTaskConfig.getInstance().checkIsOrbmentTask(_passId))
               {
                  _show = true;
               }
               showGainOrbment();
            }
         }
         reportData(_logData);
      }
      
      public static function reportData(param1:Array) : void
      {
         var _loc3_:Array = null;
         var _loc7_:Date = null;
         var _loc10_:String = null;
         var _loc8_:String = null;
         var _loc11_:String = null;
         var _loc4_:String = null;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc2_:Array = null;
         if(param1.length > 0)
         {
            _loc3_ = [];
            _loc7_ = DateManage.getInstance().getTime();
            _loc10_ = DateManage.getInstance().getDateStr(_loc7_);
            _loc10_ = _loc10_ + (" " + _loc7_.getHours() + ":" + _loc7_.getMinutes() + ":" + _loc7_.getSeconds());
            _loc8_ = "";
            _loc11_ = "";
            _loc4_ = "";
            _loc9_ = 0;
            while(_loc9_ < param1.length)
            {
               _loc5_ = int(param1[_loc9_][0]);
               if(_loc9_ != 0)
               {
                  _loc4_ += ",";
                  _loc11_ += ",";
                  _loc8_ += ",";
               }
               _loc4_ += param1[_loc9_][1].toString();
               _loc11_ += param1[_loc9_][0].toString();
               _loc6_ = GameData.g_propList.getProp(_loc5_);
               if(_loc6_)
               {
                  _loc8_ += _loc6_.name;
               }
               _loc9_++;
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "userName":GameData.me.name,
               "time":_loc7_.getTime() / 1000,
               "server":CommonUtils.getServerDesc(),
               "date":_loc10_,
               "itemId":_loc11_,
               "name":_loc8_,
               "count":_loc4_
            });
            ReportLogUtils.send(_loc2_,"orbmentFragmentGet");
         }
      }
      
      public static function onUpdateOrbmentSynth(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("收到星魂合成信息");
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         OrbmentModule.getInstance().receiveSynthResult(_loc3_,_loc2_);
         NewOrbmentControl.getInstance().receiveSynthResult(_loc3_,_loc2_);
      }
      
      public static function onUpdateOrbmentTask(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 8)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = int(ByteArrayUtilsForRead.readShort(param1));
            trace("收到星魂活动信息:_countryId:",_loc3_,", _hasRewarded:",_loc2_);
            OrbmentTaskModule.getInstance().getRewardState(_loc3_,1 - _loc2_,false);
            _loc4_++;
         }
         OrbmentTaskModule.getInstance().refresh();
      }
      
      public static function onGetOrbmentTaskReward(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         trace("收到星魂活动领奖信息:_countryId:",_loc3_,", _result:",_loc2_);
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("领取成功");
         }
         else
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  if(GPControl.getInstance().myGPData.vipLevel >= 5)
                  {
                     HintTextControl.getInstance().showMsgById(2506);
                  }
                  else
                  {
                     HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
                  }
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("奖励物品不存在");
                  break;
               case 10:
                  PromptControl.getInstance().autoDestroyText("领取失败");
                  break;
               case 11:
                  PromptControl.getInstance().autoDestroyText("你还未完成所有关卡，无法领取奖励");
                  break;
               case 12:
                  PromptControl.getInstance().autoDestroyText("你已经领取过这个奖励了");
                  OrbmentTaskModule.getInstance().getRewardState(_loc3_,0,true);
            }
         }
      }
      
      public static function onGetEnterOrbmentTaskResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("出战武魂等级不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你还没有开启这个难度");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("进入副本次数太多");
         }
      }
      
      public static function onGetSoulOrbmentInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readShort(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_[int(_loc2_ % 10)] = {
               "level":_loc7_,
               "item":_loc11_
            };
            _loc5_++;
         }
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:SoulSlotData = SoulModel.getInstance().getSoul(_loc6_);
         if(!_loc10_ || _loc10_.ball.itemId != _loc8_)
         {
            PromptControl.getInstance().debugText("收到的武魂星盘信息和实际不符合");
         }
         else
         {
            _loc10_.ball.getOrbmentInfo(_loc9_,_loc3_);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("Soul_Skill_Change"));
            OrbmentModule.getInstance().refresh();
            NewOrbmentControl.getInstance().receiveSoulOrbmentInfo(_loc10_);
            SoulControl.getInstance().updateSoulPanel();
            RoleInfoManager.updateRole(GameData.me);
         }
      }
      
      public static function onGetSoulOrbmentUpgrade(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("升级成功");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("在该位置无武魂");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("前一个插槽未开启");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("武魂未达到开启该插槽的等级");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyText("插槽已到最大等级了");
               break;
            case 15:
               PromptControl.getInstance().autoDestroyText("升级材料不够");
               break;
            case 16:
               PromptControl.getInstance().autoDestroyText("升级失败");
               break;
            case 20:
               PromptControl.getInstance().autoDestroyText("星魂系统未开放");
         }
      }
      
      public static function onGetSoulOrbmentSetItem(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         OrbmentModule.getInstance().receiveSetItemResult(_loc3_,_loc2_);
      }
      
      public static function onGetSoulOrbmentStoneRecord(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         trace("收到石头历史信息");
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            OrbmentConfig.getInstance().getOldStone(_loc2_);
            _loc4_++;
         }
         OrbmentConfig.getInstance().recheckSynthArr();
      }
      
      public static function onSoulOrbmentActiveSkillResult(param1:ByteArray) : void
      {
         var _loc5_:SoulSlotData = null;
         trace("收到安装技能返回信息");
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readInt())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("替换成功");
               _loc5_ = SoulModel.getInstance().getSoul(_loc3_);
               _loc5_.ball.orbmentSkill = _loc2_;
               OrbmentModule.getInstance().refreshSkillPanel();
               OrbmentModule.getInstance().refresh();
               NewOrbmentControl.getInstance().receiveOrbmentSkillChanged(_loc5_);
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("Soul_Skill_Change"));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("使用技能需要的属性不满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("学习失败");
         }
      }
      
      public static function onSoulOrbmentResolve(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int;
         switch(_loc5_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("分解成功");
               NewOrbmentControl.getInstance().cleanResolve();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ResolveId":_loc4_,
                  "Type:":(_loc3_ < 2 ? "免费" : "碎星锤")
               });
               ReportLogUtils.send(_loc2_,"OrbmentOneResolve");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("本周次数已用完");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("删除星魂石失败");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("该星魂石不能分解");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("碎星锤不足");
         }
      }
      
      public static function onSoulOrbmentSkillWakeUp(param1:ByteArray) : void
      {
         var _loc4_:String = param1.readUTF();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "soulSpecId":_loc4_,
            "soulId":_loc6_,
            "itemId":_loc3_,
            "itemNum":_loc5_
         });
         ReportLogUtils.send(_loc2_,"OrbmentSkillWakeUp");
      }
      
      public static function onSoulOrbmentSkillBack(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:String = param1.readUTF();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("溯原成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc6_,
                  "soulUid":_loc5_,
                  "itemId":_loc3_,
                  "itemNum":_loc4_
               });
               ReportLogUtils.send(_loc2_,"OrbmentSkillBack");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("该技能未觉醒");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不是高级星魂技能");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("消耗道具不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满或礼包获得达到上限");
         }
      }
   }
}

