package net.protocol.pk
{
   import cfg.Global;
   import control.compete.CompeteModule;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import data.soul.SoulPKModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import net.Gateway;
   import newFunc.fairRace.FairRaceSend;
   import ui.chat.ChatPrompt;
   import ui.loading.FightLoadingControl;
   import ui.log.LogManager;
   import ui.pk.PKControl;
   import ui.pk.PKInviteWindowControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   
   public final class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.pk.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5889,receiveInvitePK);
         Gateway.register(5891,receiveRefusePK);
         Gateway.register(5892,receiveInvitePKTimeOut);
         Gateway.register(5893,receiveRandGeneral);
         Gateway.register(5894,receiveOtherGeneral);
         Gateway.register(5897,receivePreparePhrase);
         Gateway.register(5898,receiveFightPhrase);
         Gateway.register(5900,receiveFightRes);
         Gateway.register(5899,receivePresentPhrase);
         Gateway.register(5901,receiveKillTwo);
         Gateway.register(5902,receiveKillThree);
         Gateway.register(5903,receivePkRes);
         Gateway.register(5905,onPkException);
         Gateway.register(5906,onPKOhterOffline);
         Gateway.register(5896,onEnterPK);
         Gateway.register(5908,onOtherLoadResOK);
      }
      
      public static function receiveInvitePK(param1:ByteArray) : void
      {
         var _loc3_:String = ByteArrayUtils.readString(param1);
         var _loc2_:int = param1.readByte();
         var _loc4_:int = param1.readByte();
         var _loc5_:PlayerData = new PlayerData();
         _loc5_.name = _loc3_;
         _loc5_.sex = _loc2_;
         _loc5_.level = _loc4_;
         LogManager.logTrace("protocol.pk.CallbackReceiver","收到PK邀请：",_loc3_,_loc2_,_loc4_);
         PKInviteWindowControl.getInstance().openInvitePKRole(_loc5_);
      }
      
      public static function receiveInvitePKTimeOut(param1:ByteArray) : void
      {
         PKInviteWindowControl.getInstance().setInvitePKRoleTimeOut();
      }
      
      public static function receiveRandGeneral(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Array = new Array(0,0,0);
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc5_[_loc6_] = _loc4_;
            _loc6_++;
         }
         var _loc7_:String = "您选择武将超时，系统帮助您选择了3个武将：" + _loc5_[0] + " " + _loc5_[1] + " " + _loc5_[2];
      }
      
      public static function receiveOtherGeneral(param1:ByteArray) : void
      {
         var _loc2_:SoulSlotData = null;
         var _loc4_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc5_:Array = new Array(0,0,0);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc4_ = param1.readInt();
            _loc2_ = new SoulSlotData();
            _loc2_.slotId = _loc3_ + 1;
            _loc2_.itemId = param1.readInt();
            _loc6_ = GameData.g_propList.getProp(_loc2_.itemId);
            _loc6_.soulBallLv = param1.readInt();
            _loc2_.ball = _loc6_;
            SoulPKModel.getInstance().putSlotData(0,_loc2_.slotId,_loc2_);
            _loc3_++;
         }
      }
      
      public static function receiveRefusePK(param1:ByteArray) : void
      {
         var _loc3_:PlayerData = null;
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 1)
         {
            _loc3_ = new PlayerData();
            _loc3_.id = param1.readInt();
            _loc3_.name = ByteArrayUtils.readString(param1);
            _loc3_.level = param1.readByte();
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>[" + _loc3_.name + "]</font>拒绝了您的切磋邀请。");
            ChatPrompt.showName(_loc3_.name + "拒绝了您的切磋邀请。",_loc3_.name,_loc3_.id);
            LogManager.logTrace("protocol.pk.CallbackReceiver"," 收到邀请切磋的回应：",_loc3_.id,_loc3_.name,_loc3_.level);
         }
         else if(_loc2_ == 3)
         {
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>邀请您切磋的玩家下线了。</font>");
         }
         else if(_loc2_ == 4)
         {
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>您的切磋邀请对象下线了。</font>");
         }
         else if(_loc2_ == 2)
         {
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>您的切磋邀请超时了。</font>");
         }
         else if(_loc2_ == 5)
         {
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>最少需要3个不同的武魂才能切磋。</font>");
         }
         else if(_loc2_ == 6)
         {
            PromptControl.getInstance().autoDestroyText("<font color=\'#00FF00\'>对方已经激活的武魂数量不足3个。</font>");
         }
      }
      
      public static function receivePresentPhrase(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc3_:String = "进入第" + _loc2_ + "轮 表现 阶段";
         PKControl.getInstance().preparePK();
      }
      
      public static function receivePreparePhrase(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc3_:String = "进入第" + _loc2_ + "轮 准备 阶段";
         if(_loc2_ == 1)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_SHOWOTHERSLOT"));
         }
         PKControl.getInstance().resetPanelDir();
         PKControl.getInstance().preparePK();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_SWITCHSTATE",2));
      }
      
      public static function receiveFightPhrase(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc3_:String = "进入第" + _loc2_ + "轮 战斗 阶段";
         PKControl.getInstance().startPK();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_SWITCHSTATE",3));
      }
      
      public static function receiveFightRes(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readByte();
         var _loc2_:int = param1.readByte();
         var _loc4_:String = "第" + _loc3_ + "轮 切磋 结果: ";
         if(_loc2_ == 1)
         {
            _loc4_ += "胜利";
         }
         else if(_loc2_ == 2)
         {
            _loc4_ += "失败";
         }
         else if(_loc2_ == 3)
         {
            _loc4_ += "平局";
         }
         PKControl.getInstance().isTimeOut(_loc2_);
      }
      
      public static function receiveKillTwo(param1:ByteArray) : void
      {
         var _loc2_:String = "二连斩";
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_SWITCHSTATE",6));
      }
      
      public static function receiveKillThree(param1:ByteArray) : void
      {
         var _loc2_:String = "三连斩";
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_SWITCHSTATE",7));
      }
      
      public static function receivePkRes(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc3_:String = "切磋最终结果: ";
         if(_loc2_ == 1)
         {
            _loc3_ += "胜利";
         }
         else if(_loc2_ == 2)
         {
            _loc3_ += "失败";
         }
         else if(_loc2_ == 3)
         {
            _loc3_ += "平局";
         }
         PKControl.getInstance().showResultView(_loc2_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_THEEND",_loc2_));
      }
      
      public static function onPkException(param1:ByteArray) : void
      {
         PromptControl.getInstance().autoDestroyText("切磋出现异常，退出切磋！");
         CompeteModule.getInstance().removeClientBuff();
         FightLoadingControl.getInstance().closeMe();
      }
      
      public static function onPKOhterOffline(param1:ByteArray) : void
      {
         PromptControl.getInstance().autoDestroyText("对手被你的威名吓倒，逃离了战场，你获得了胜利。");
         PKControl.getInstance().showResultView(1);
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            PKRaceControl.getInstance().getWheelInfo();
         }
         else if(RoomControl.getInstance().checkInRoomType(52))
         {
            BeastRaceControl.getInstance().getBeastRaceInfo();
         }
         else if(RoomControl.getInstance().checkInRoomType(53))
         {
            FairRaceSend.sendGetFairRaceInfo();
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_THEEND",1));
      }
      
      public static function onEnterPK(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         RoleInfoManager.resetPKRoleData(_loc3_,_loc2_);
         PKControl.getInstance().resetRoleId(_loc3_,_loc2_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_SWITCHSTATE",1));
      }
      
      public static function onOtherLoadResOK(param1:ByteArray) : void
      {
         PKControl.getInstance().onOtherLoadResOK();
      }
   }
}

