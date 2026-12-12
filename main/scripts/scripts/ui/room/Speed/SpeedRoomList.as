package ui.room.Speed
{
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.SoulAvatarData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import ui.room.RoomEvent;
   import ui.room.RoomListPanel;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class SpeedRoomList extends RoomListPanel
   {
      
      private var m_btnViewReward:F_button;
      
      private var m_btnViewRule:F_button;
      
      private var m_btnViewRank:F_button;
      
      private var m_btnGetReward:F_button;
      
      private var m_btnHistory:F_button;
      
      private var m_textFastest:F_label;
      
      private var m_textMyFastest:F_label;
      
      private var m_textCountLimit:F_label;
      
      private var m_textGPCountLimit:F_label;
      
      private var m_mcSpeedOld:MovieClip;
      
      private var m_mcSpeed:MovieClip;
      
      private var m_mcSpeedDes:MovieClip;
      
      private var m_mcBoss:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_btnDialy:F_button;
      
      public function SpeedRoomList(param1:MovieClip)
      {
         super(param1,"Fla_SpeedRoomList_Mc",["SpeedRoomResource"]);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.layer = 7;
         this.move(290,0);
         moveable = false;
      }
      
      override protected function initName() : void
      {
         m_pageSize = 6;
         m_roomItemType = 3;
         super.initName();
         initOther();
      }
      
      private function initOther() : void
      {
         m_btnViewReward = new F_button(m_mainView["fla_btnViewReward"] as SimpleButton);
         m_btnViewRule = new F_button(m_mainView["fla_btnViewRule"] as SimpleButton);
         m_btnViewRank = new F_button(m_mainView["fla_btnViewRank"] as SimpleButton);
         m_btnGetReward = new F_button(m_mainView["fla_btnGetReward"] as SimpleButton);
         m_textMyFastest = new F_label(m_mainView["fla_textMyFastest"] as TextField);
         m_textCountLimit = new F_label(m_mainView["fla_textCountLimit"] as TextField);
         m_textGPCountLimit = new F_label(m_mainView["fla_textGPCountLimit"] as TextField);
         m_btnHistory = new F_button(m_mainView["fla_btnHistory"] as SimpleButton);
         SpeedRankControl.getInstance().pushFirstRank(m_mainView["fla_mcRankItem"] as MovieClip);
         m_mcSpeedOld = m_mainView["fla_mcSpeedOld"];
         m_mcSpeedOld.visible = false;
         m_mcSpeed = m_mainView["fla_mcSpeed"];
         m_mcSpeed.visible = false;
         m_mcSpeedDes = m_mainView["fla_mcSpeedDes"];
         m_mcSpeedDes.visible = false;
         m_mcBoss = m_mainView["fla_mcBoss"];
         m_mcBoss.visible = false;
         m_soulAvatar = new ResetBitmap();
         m_mcBoss["fla_mcSoulSlot"].addChild(m_soulAvatar);
         m_btnDialy = new F_button(m_mainView["fla_btnViewRewardDaily"]);
      }
      
      private function onClickGetReward(param1:MouseEvent) : void
      {
         SpeedRewardControl.getInstance().openMySpeedRewardPanel();
      }
      
      private function onClickViewReward(param1:MouseEvent) : void
      {
         SpeedRewardControl.getInstance().openSpeedRewardPanel();
      }
      
      private function onClickViewRule(param1:MouseEvent) : void
      {
         SpeedRuleControl.getInstance().openSpeedRulePanel();
      }
      
      private function onClickViewRank(param1:MouseEvent) : void
      {
         SpeedRankControl.getInstance().openSpeedRankPanel();
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 5)
         {
            return true;
         }
         return false;
      }
      
      private function addAllListener() : void
      {
         var _loc1_:int = 0;
         if(this.m_loadCompleted)
         {
            m_btnViewReward.addEventListener("click",onClickViewReward);
            m_btnViewRule.addEventListener("click",onClickViewRule);
            m_btnViewRank.addEventListener("click",onClickViewRank);
            m_btnGetReward.addEventListener("click",onClickGetReward);
            m_btnHistory.addEventListener("click",onShowHistory);
            m_btnDialy.addEventListener("click",onClickViewReward);
            _loc1_ = RoomControl.getInstance().stateData.roomType;
            if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
            {
               m_mcSpeedOld.visible = false;
               m_mcSpeed.visible = true;
               m_mcSpeedDes.visible = false;
               m_mcBoss.visible = true;
               updateBoss(_loc1_);
            }
            else
            {
               m_mcSpeedOld.visible = true;
               m_mcSpeed.visible = false;
               m_mcSpeedDes.visible = true;
               m_mcBoss.visible = false;
            }
         }
      }
      
      private function removeAllListener() : void
      {
         m_btnViewReward.removeEventListener("click",onClickViewReward);
         m_btnViewRule.removeEventListener("click",onClickViewRule);
         m_btnViewRank.removeEventListener("click",onClickViewRank);
         m_btnGetReward.removeEventListener("click",onClickGetReward);
         m_btnHistory.removeEventListener("click",onShowHistory);
         m_btnDialy.removeEventListener("click",onClickViewReward);
      }
      
      private function updatePanelInfo() : void
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:String = null;
         var _loc5_:String = null;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
         {
            m_btnViewReward.visible = false;
            m_btnDialy.visible = true;
            _loc4_ = SpeedListData.getInstance().getTopsSpeedByPassId(_loc1_);
            _loc6_ = int(_loc4_[0]);
            if(_loc4_[1] != 0)
            {
               this.m_btnGetReward.enabled = true;
            }
            else
            {
               this.m_btnGetReward.enabled = false;
            }
         }
         else
         {
            _loc6_ = SpeedListData.getInstance().myBestTime;
            if(SpeedListData.getInstance().preBestTime != 0)
            {
               this.m_btnGetReward.enabled = true;
            }
            else
            {
               this.m_btnGetReward.enabled = false;
            }
            m_btnViewReward.visible = true;
            m_btnDialy.visible = false;
         }
         if(_loc6_ == 0)
         {
            _loc7_ = "未通关";
         }
         else
         {
            _loc7_ = int(_loc6_ / 60) + "分";
            _loc6_ %= 60;
            if(_loc6_ != 0)
            {
               _loc7_ += _loc6_ + "秒";
            }
         }
         m_textMyFastest.text = _loc7_;
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(_loc1_));
         var _loc3_:Array = AdventureModel.getInstance().getDataById(_loc1_).countList;
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            if(_loc2_ < _loc3_[0])
            {
               _loc7_ = _loc3_[0] - _loc2_ + "/";
               _loc5_ = _loc3_[1] + "/";
            }
            else
            {
               _loc7_ = "0/";
               _loc5_ = _loc3_[0] + _loc3_[1] - _loc2_ + "/";
            }
         }
         else
         {
            _loc7_ = _loc3_[0] - _loc2_ + "/";
            _loc5_ = "0/";
         }
         _loc7_ += _loc3_[0];
         _loc5_ += _loc3_[1];
         m_textCountLimit.text = _loc7_;
         m_textGPCountLimit.text = _loc5_;
         SpeedRewardControl.getInstance().refresh();
      }
      
      override protected function onQuickEnterRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         if(!canEnterRoom())
         {
            return;
         }
         super.onQuickEnterRoom(param1);
      }
      
      override public function onCreatRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         if(!canEnterRoom())
         {
            return;
         }
         super.onCreatRoom(param1);
      }
      
      override public function onRoomClick(param1:RoomEvent, param2:Boolean = true) : void
      {
         if(!canEnterRoom())
         {
            return;
         }
         super.onRoomClick(param1);
      }
      
      private function canEnterRoom() : Boolean
      {
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(!RoomControl.getInstance().checkLevelEnough(_loc1_))
         {
            return false;
         }
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(_loc1_));
         var _loc3_:Array = AdventureModel.getInstance().getDataById(_loc1_).countList;
         var _loc4_:int = int(_loc3_[0]);
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            _loc4_ += _loc3_[1];
         }
         if(_loc2_ >= _loc4_)
         {
            PromptControl.getInstance().autoDestroyText("今天的进入次数到达上限");
            return false;
         }
         return true;
      }
      
      private function onShowHistory(param1:MouseEvent) : void
      {
         SpeedRankControl.getInstance().showHistory();
      }
      
      override public function update() : void
      {
         super.update();
         updatePanelInfo();
         this.addAllListener();
      }
      
      override public function show() : void
      {
         super.show();
         addAllListener();
      }
      
      override public function hide() : void
      {
         super.hide();
         removeAllListener();
         isShowTopsSpeed();
      }
      
      private function updateBoss(param1:int) : void
      {
         var _loc2_:SoulAvatarData = null;
         var _loc4_:String = null;
         var _loc3_:HunterData = HunterDataModel.getInstance().getSpeedDataByPassId(param1);
         if(_loc3_)
         {
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_.itemId);
            _loc4_ = _loc2_.avatarName;
            m_soulAvatar.getBitmapDataByStr(_loc4_ + "_big",15);
         }
      }
      
      private function isShowTopsSpeed() : void
      {
      }
   }
}

