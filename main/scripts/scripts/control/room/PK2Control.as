package control.room
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitActionWhenPK;
   import control.compete.CompeteChannelDataControl;
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.events.Event;
   import flash.geom.Point;
   import net.protocol.pk2.Send;
   import net.protocol.room.Send;
   import ui.compete.CompeteEvaluatePlayerItemData;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.room.PK2.PK2ChannelControler;
   import ui.room.PK2.loading.PK2LoadingPanel;
   import ui.room.pk3.PK3LoadingPanel;
   import utils.baseAnimation.AnimationFactory;
   
   public class PK2Control
   {
      
      private static const DELAY_TIME:int = 3000;
      
      private static const COUNT_DOWN:int = 180;
      
      private static var g_instance:PK2Control;
      
      public static const ANNOUNCE_TYPE_FIRSTBLOOD:int = 0;
      
      public static const ANNOUNCE_TYPE_KILL_COUNT:int = 1;
      
      public static const ANNOUNCE_TYPE_NOT_DEAD:int = 2;
      
      private var m_loadingPanel:PK2LoadingPanel;
      
      private var m_loadingPK3:PK3LoadingPanel;
      
      private var m_progressArr:Array;
      
      private var m_count:int;
      
      private var m_isComplete:Boolean = false;
      
      private var m_campKillCount:Array;
      
      private var m_playerKillCountArr:Array;
      
      private var m_limitBuff:BuffLimitActionWhenPK;
      
      private var m_socialList:Array;
      
      private var m_playerList:Array;
      
      private var m_isWin:Boolean;
      
      private var m_objIdArr:Array = [];
      
      private var m_iconArr:Array;
      
      private var m_hasGetAllIcon:Boolean;
      
      public function PK2Control()
      {
         super();
      }
      
      public static function getInstance() : PK2Control
      {
         if(!g_instance)
         {
            g_instance = new PK2Control();
         }
         return g_instance;
      }
      
      public static function getPictureById(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = "CompeteAnimation_PKIcon_FirstBlood_Png";
               break;
            case 1:
            case 2:
            case 3:
            case 4:
               _loc2_ = "CompeteAnimation_PKIcon_Kill" + param1 + "_Png";
               break;
            case 5:
               _loc2_ = "CompeteAnimation_PKIcon_Undead_Png";
         }
         return _loc2_;
      }
      
      public static function getIconDescById(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = "第一滴血";
               break;
            case 1:
               _loc2_ = "双杀";
               break;
            case 2:
               _loc2_ = "三杀";
               break;
            case 3:
               _loc2_ = "四杀";
               break;
            case 4:
               _loc2_ = "五杀";
               break;
            case 5:
               _loc2_ = "不死小强";
         }
         return _loc2_;
      }
      
      public function set socialList(param1:Array) : void
      {
         m_socialList = param1;
      }
      
      public function getPlayerListBySocial(param1:int) : Array
      {
         if(m_socialList)
         {
            return m_socialList[param1];
         }
         return null;
      }
      
      public function get playerList() : Array
      {
         return m_playerList;
      }
      
      public function openPK2RoomList() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         var _loc1_:int = CompeteChannelDataControl.getInstance().getFirstPK2Room();
         RoomControl.getInstance().setRoomType(_loc1_);
         RoomControl.getInstance().openHallPanel(8,true);
      }
      
      public function openPK3RoomList() : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         var _loc1_:int = CompeteChannelDataControl.getInstance().getFirstPK3Room();
         RoomControl.getInstance().setRoomType(_loc1_);
         RoomControl.getInstance().openHallPanel(9,true);
      }
      
      public function checkStartPK2Match() : void
      {
         if(ServerList.isInFightServer)
         {
            this.requestStartPK2Match();
         }
         else
         {
            PK2SwitchServerControl.getInstance().requestCalculate();
         }
      }
      
      public function requestStartPK2Match() : void
      {
         net.protocol.room.Send.requestStartPK2Match();
      }
      
      public function requestStopPK2Match() : void
      {
         net.protocol.room.Send.requestStopPK22Match();
      }
      
      public function receiveEnterPK2(param1:Array) : void
      {
         m_playerList = param1;
         this.m_playerKillCountArr = [];
         this.clearAllIcon();
         CompeteModule.getInstance().clearCheckPosition();
         RoleInfoManager.setProfileVisible(true);
         this.receivePlayerArr(param1);
         RoleInfoManager.resetRolePos(param1);
         RoomControl.getInstance().stateData.isStartMatch = false;
         net.protocol.pk2.Send.sendLoadResOK();
         m_count = 0;
         this.openLoadingPanel();
         this.setPlayerArr(param1);
         m_count = m_count + 1;
         if(staticCFG.isPK2Compete)
         {
            this.m_loadingPanel.setPercent(m_count,100);
         }
         else if(staticCFG.isPK3Compete)
         {
            this.m_loadingPK3.setPercent(m_count,100);
         }
         m_isComplete = false;
         this.addBuff();
      }
      
      private function addBuff() : void
      {
         if(staticCFG.currentFightArea == 11 || staticCFG.currentFightArea == 12)
         {
            this.m_limitBuff = new BuffLimitActionWhenPK(GameData.me);
            BuffControl.getInstance().addClientBuff(this.m_limitBuff,GameData.g_id);
         }
      }
      
      private function removeBuff() : void
      {
         if(m_limitBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_limitBuff.id);
         }
      }
      
      public function receivePK2End(param1:int) : void
      {
         PromptControl.getInstance().debugText("PK2结束，胜利阵营是：" + param1 + " 玩家是否胜利:" + (GameData.me.social == param1));
         m_isComplete = true;
         if(param1 == 0)
         {
            CompeteViewControl.getInstance().playDrawAnimation();
         }
         else if(this.isKillEnd())
         {
            SceneAnimationControl.getInstance().addSlowDown();
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",slowDownEnd);
            if(param1 == GameData.me.social)
            {
               m_isWin = true;
            }
            else
            {
               m_isWin = false;
            }
         }
         else
         {
            CompeteViewControl.getInstance().playTimeoutAnimation();
         }
         this.addBuff();
         RoleInfoManager.stopPK2CountDown();
         checkAnnounce();
      }
      
      private function slowDownEnd(param1:Event) : void
      {
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",slowDownEnd);
         if(m_isWin)
         {
            CompeteViewControl.getInstance().playWinAnimation();
         }
         else
         {
            CompeteViewControl.getInstance().playLoseAnimation();
         }
      }
      
      private function isKillEnd() : Boolean
      {
         if(RoomControl.getInstance().stateData.roomType == PK2ChannelControler.CHANNEL_ARR[4])
         {
            return true;
         }
         if(staticCFG.isPK2Compete)
         {
            return isPK2KillEnd();
         }
         if(staticCFG.isPK3Compete)
         {
            return isPK3KillEnd();
         }
         return true;
      }
      
      private function isPK3KillEnd() : Boolean
      {
         return true;
      }
      
      private function isPK2KillEnd() : Boolean
      {
         for each(var _loc1_:int in m_campKillCount)
         {
            if(_loc1_ >= 5)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get isComplete() : Boolean
      {
         return m_isComplete;
      }
      
      public function receiveLoadResSuccess(param1:int) : void
      {
         PromptControl.getInstance().debugText(param1 + "加载PK2资源结束");
         if(staticCFG.isPK2Compete)
         {
            m_loadingPanel.setPercentByPid(param1,100);
         }
         else if(staticCFG.isPK3Compete)
         {
            m_loadingPK3.setPercentByPid(param1,100);
         }
         m_count = m_count + 1;
         if(m_count >= 4)
         {
            DelayManage.getInstance().doDelay(3000,this.hideLoadingPanel);
         }
      }
      
      public function receivePK2Start() : void
      {
         PromptControl.getInstance().debugText("PK2开始游戏");
         RoleInfoManager.startPK2CountDown(180);
         DelayManage.getInstance().doDelay(3000,this.hideLoadingPanel);
      }
      
      public function receivePK2Exception() : void
      {
         PromptControl.getInstance().autoDestroyText("对方队伍临阵逃脱，请重新进入");
         PromptControl.getInstance().debugText("其实是有异常。。。");
         if(this.m_loadingPanel)
         {
            this.m_loadingPanel.hide();
         }
         if(this.m_loadingPK3)
         {
            this.m_loadingPK3.hide();
         }
      }
      
      public function getKillCountByObjId(param1:int) : PK2KillCount
      {
         if(!m_playerKillCountArr)
         {
            m_playerKillCountArr = [];
         }
         if(!m_playerKillCountArr[param1])
         {
            m_playerKillCountArr[param1] = new PK2KillCount(param1);
         }
         return m_playerKillCountArr[param1];
      }
      
      public function receiveKillCount(param1:Array) : void
      {
         var _loc3_:String = "收到杀人数据变化";
         for each(var _loc2_:int in param1)
         {
            _loc3_ += "阵营" + _loc2_ + "杀人数:" + param1[_loc2_];
         }
         m_campKillCount = param1;
         RoleInfoManager.setPK2Count(param1);
         PromptControl.getInstance().debugText(_loc3_);
      }
      
      public function openLoadingPanel() : void
      {
         if(staticCFG.isPK2Compete)
         {
            if(!this.m_loadingPanel)
            {
               this.m_loadingPanel = new PK2LoadingPanel();
            }
            this.m_loadingPanel.show();
         }
         else if(staticCFG.isPK3Compete)
         {
            if(!this.m_loadingPK3)
            {
               this.m_loadingPK3 = new PK3LoadingPanel();
            }
            this.m_loadingPK3.show();
         }
      }
      
      public function setPlayerArr(param1:Array) : void
      {
         if(staticCFG.isPK2Compete)
         {
            if(!this.m_loadingPanel)
            {
               this.m_loadingPanel = new PK2LoadingPanel();
            }
            m_loadingPanel.setPlayerArr(param1);
         }
         else if(staticCFG.isPK3Compete)
         {
            if(!this.m_loadingPK3)
            {
               this.m_loadingPK3 = new PK3LoadingPanel();
            }
            m_loadingPK3.setPlayerArr(param1);
         }
      }
      
      public function getPlayerByObjId(param1:int) : PlayerData
      {
         return m_objIdArr[param1];
      }
      
      private function receivePlayerArr(param1:Array) : void
      {
         m_objIdArr = [];
         for each(var _loc2_:PlayerData in param1)
         {
            m_objIdArr[_loc2_.objId] = _loc2_;
         }
      }
      
      private function hideLoadingPanel() : void
      {
         if(staticCFG.isPK2Compete)
         {
            this.m_loadingPanel.hide();
            CompeteViewControl.getInstance().playGoAnimation();
         }
         else if(staticCFG.isPK3Compete)
         {
            this.m_loadingPK3.hide();
            AnimationFactory.getMcAnimation("Fla_PK3v3_Start_Hint",new Point(180,360),Global.g_SceneManager.getLayer(7)).start();
         }
         this.removeBuff();
      }
      
      public function receivePlayerRebirth(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:PlayerData = null;
         var _loc5_:PlayerData = this.getPlayerByObjId(param1);
         if(_loc5_)
         {
            _loc4_ = GameData.g_playerList.getPlayer(_loc5_.id);
            if(_loc4_)
            {
               _loc4_.x = param2;
               _loc4_.y = param3;
            }
         }
      }
      
      public function announce(param1:int, param2:Array) : void
      {
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc4_:int = int(param2[0]);
         var _loc6_:PlayerData = this.getPlayerByObjId(_loc4_);
         if(_loc6_)
         {
            _loc5_ = _loc6_.name;
            switch(param1)
            {
               case 0:
                  _loc3_ = _loc5_ + "斩获第一滴血";
                  break;
               case 1:
                  switch(param2[1])
                  {
                     case 2:
                        _loc3_ = _loc5_ + "连杀两人，快去阻止他吧";
                        break;
                     case 3:
                        _loc3_ = _loc5_ + "连杀三人，还有人敢向他挑战吗";
                        break;
                     case 4:
                        _loc3_ = _loc5_ + "连杀四人，只能祈祷他放弃杀戮了";
                        break;
                     case 5:
                        _loc3_ = _loc5_ + "连杀五人，他已经成为世界的主宰";
                  }
                  break;
               case 2:
                  _loc3_ = _loc5_ + "历经大战安全存活，号称不死小强";
            }
         }
         if(_loc3_ && _loc3_ != "")
         {
            PromptControl.getInstance().autoDestroyText(_loc3_);
         }
      }
      
      public function checkAnnounce() : void
      {
         for each(var _loc1_:PK2KillCount in this.m_playerKillCountArr)
         {
            if(_loc1_.undead == 1)
            {
               this.announce(2,[_loc1_.objId]);
            }
         }
      }
      
      public function checkPKIcon(param1:CompeteEvaluatePlayerItemData) : void
      {
         this.getAllIconArr();
         if(m_iconArr && m_iconArr[param1.playerData.id])
         {
            param1.iconArr = m_iconArr[param1.playerData.id];
         }
         else
         {
            param1.iconArr = null;
         }
      }
      
      private function clearAllIcon() : void
      {
         this.m_hasGetAllIcon = false;
         this.m_iconArr = [];
      }
      
      private function getAllIconArr() : void
      {
         if(this.m_hasGetAllIcon)
         {
            return;
         }
         for each(var _loc1_:PK2KillCount in this.m_playerKillCountArr)
         {
            if(_loc1_.isFirstBlood)
            {
               this.pushIcon(_loc1_.objId,1);
            }
            if(_loc1_.killMax >= 2)
            {
               this.pushIcon(_loc1_.objId,_loc1_.killMax);
            }
            if(_loc1_.undead)
            {
               this.pushIcon(_loc1_.objId,6);
            }
         }
         m_hasGetAllIcon = true;
      }
      
      private function pushIcon(param1:int, param2:int) : void
      {
         var _loc3_:PlayerData = this.getPlayerByObjId(param1);
         if(_loc3_)
         {
            this.addIconToPlayer(_loc3_.id,param2);
         }
      }
      
      private function addIconToPlayer(param1:int, param2:int) : void
      {
         if(!this.m_iconArr)
         {
            m_iconArr = [];
         }
         if(!m_iconArr[param1])
         {
            m_iconArr[param1] = [];
         }
         (m_iconArr[param1] as Array).push(param2);
      }
   }
}

