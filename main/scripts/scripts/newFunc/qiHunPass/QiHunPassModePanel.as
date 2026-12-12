package newFunc.qiHunPass
{
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.teamHall.TeamHallSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.F_checkBoxGroup;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class QiHunPassModePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_itemVec:Vector.<QiHunPassGridItem>;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcOpenDay:MovieClip;
      
      private var m_mcFight:MovieClip;
      
      private var m_txtLeftCount:TextField;
      
      private var m_btnFindTeam:SimpleButton;
      
      private var m_btnCreateTeam:SimpleButton;
      
      private var m_btnJoinTeam:SimpleButton;
      
      private var m_mcUnLockCondition:MovieClip;
      
      private var m_txtCondition1:TextField;
      
      private var m_txtCondition2:TextField;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_mcBtnVec:Vector.<MovieClip>;
      
      private var m_mcBgVec:Vector.<MovieClip>;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcLockVec:Vector.<MovieClip>;
      
      private var m_passTabBar:F_tabBar;
      
      private var m_passIndex:int;
      
      private var m_modelIndex:int;
      
      private var m_rewardArr:Array;
      
      private const MODEL_NAME:Array = ["","普通","精英","冒险","无双","炼狱"];
      
      private var m_maxPassCnt:int = 3;
      
      public function QiHunPassModePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      private function initUI() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         m_passTabBar = new F_tabBar();
         m_passTabBar.pushSimpleBtn(m_content["fla_btnTab1"]);
         m_passTabBar.pushSimpleBtn(m_content["fla_btnTab2"]);
         m_passTabBar.addEventListener("itemClick",onItemClick1);
         m_passIndex = 1;
         m_modelIndex = 1;
         QiHunPassControl.getInstance().m_selectModelIndex = m_modelIndex;
         m_mcTitle = m_content["fla_mcTitle"];
         m_mcTitle.gotoAndStop(m_passIndex);
         m_mcOpenDay = m_content["fla_mcOpenDay"];
         m_mcOpenDay.gotoAndStop(m_passIndex);
         m_mcFight = m_content["fla_mcFight"];
         m_mcFight.visible = false;
         m_txtLeftCount = m_mcFight["fla_txtLfetCount"];
         m_txtLeftCount.text = "0/" + m_maxPassCnt;
         m_btnFindTeam = m_mcFight["fla_btnFindTeam"];
         m_btnFindTeam.addEventListener("click",onFindTeam);
         m_btnCreateTeam = m_mcFight["fla_btnCreateTeam"];
         m_btnCreateTeam.addEventListener("click",onCreatTeam);
         m_btnJoinTeam = m_mcFight["fla_btnQuickyTeam"];
         m_btnJoinTeam.addEventListener("click",onJoinTeam);
         m_mcUnLockCondition = m_content["fla_mcUnLockCondition"];
         m_mcUnLockCondition.visible = false;
         m_txtCondition1 = m_mcUnLockCondition["fla_txtHardLevel"];
         m_txtCondition2 = m_mcUnLockCondition["fla_txtSoulLevel"];
         m_mcLock = m_content["fla_mcLock"];
         m_itemVec = new Vector.<QiHunPassGridItem>();
         m_mcBtnVec = new Vector.<MovieClip>();
         m_mcBgVec = new Vector.<MovieClip>();
         m_mcLockVec = new Vector.<MovieClip>();
         m_checkboxGroup = new F_checkBoxGroup();
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            m_itemVec.push(new QiHunPassGridItem(m_content["fla_mcItem" + (_loc3_ + 1)] as MovieClip,_loc3_ + 1,1));
            if(_loc3_ < 5)
            {
               m_mcBtnVec.push(m_content["fla_mcBtn" + (_loc3_ + 1)] as MovieClip);
               m_mcBtnVec[_loc3_].addEventListener("click",onClickModelBtn);
               m_mcBtnVec[_loc3_].addEventListener("mouseOver",onModelBtnOver);
               m_mcBtnVec[_loc3_].addEventListener("mouseOut",onModelBtnOut);
               m_mcBtnVec[_loc3_].buttonMode = true;
               _loc2_ = m_content["fla_mcBtn" + (_loc3_ + 1)]["fla_mcLock"] as MovieClip;
               m_mcLockVec.push(_loc2_);
               _loc1_ = m_content["fla_mcBtn" + (_loc3_ + 1)]["fla_btnModel"] as MovieClip;
               _loc1_.gotoAndStop(1);
               m_mcBgVec.push(_loc1_);
               if(_loc3_ < 2)
               {
                  m_checkboxGroup.pushCheckBoxMc(m_mcUnLockCondition["fla_checkBox" + (_loc3_ + 1)] as MovieClip);
               }
            }
            _loc3_++;
         }
         if(m_mcBgVec.length > 0 && m_mcBgVec[0])
         {
            m_mcBgVec[0].gotoAndStop(2);
         }
         m_checkboxGroup.enableSelect(false);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function onItemClick1(param1:ItemClickEvent) : void
      {
         m_passIndex = this.m_passTabBar.selectIndex;
         update();
         QiHunPassControl.getInstance().setSelectPassIndex(m_passIndex);
      }
      
      private function onItemClick2(param1:ItemClickEvent) : void
      {
         m_modelIndex = this.m_modeTabBar.selectIndex;
         QiHunPassControl.getInstance().m_selectModelIndex = m_modelIndex;
         update();
      }
      
      public function resetDefaultSelection() : void
      {
         m_passIndex = 1;
         m_modelIndex = 1;
         QiHunPassControl.getInstance().m_selectPassIndex = 1;
         QiHunPassControl.getInstance().m_selectModelIndex = 1;
         update();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         this.m_passTabBar.setSelectIndexWithoutDispatchEvent(m_passIndex);
         var _loc5_:Boolean = checkOpenDayVisible();
         var _loc1_:Boolean = QiHunPassControl.getInstance().checkPrevModelPassFinished(m_passIndex,m_modelIndex);
         var _loc2_:Boolean = GameData.me && GameData.me.level >= 100;
         var _loc3_:Object = QiHunPassControl.getInstance().getModelReward(m_passIndex,m_modelIndex);
         QiHunPassControl.getInstance().m_currentAdId = _loc5_ && _loc3_ ? int(_loc3_["AdId"]) : 0;
         m_mcTitle.gotoAndStop(m_passIndex);
         m_mcOpenDay.gotoAndStop(m_passIndex);
         m_mcOpenDay.visible = !_loc5_;
         m_mcFight.visible = _loc5_ && (m_modelIndex == 1 || _loc2_ && _loc1_);
         m_mcUnLockCondition.visible = _loc5_ && m_modelIndex > 1 && (!_loc2_ || !_loc1_);
         m_txtCondition1.text = "通关" + MODEL_NAME[m_modelIndex - 1] + "难度";
         m_checkboxGroup.cleanSelected();
         if(_loc1_)
         {
            m_checkboxGroup.selectItem(1);
         }
         if(_loc2_)
         {
            m_checkboxGroup.selectItem(2);
         }
         m_rewardArr = QiHunPassControl.getInstance().getModelRewardArr(m_passIndex,m_modelIndex);
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            m_itemVec[_loc4_].update(m_rewardArr[_loc4_]);
            if(_loc4_ < 5 && m_mcLockVec[_loc4_])
            {
               m_mcLockVec[_loc4_].visible = true;
            }
            _loc4_++;
         }
         updateModeLockState();
         m_txtLeftCount.text = QiHunPassControl.getInstance().m_chanllengCountToday + "/" + m_maxPassCnt;
      }
      
      private function checkOpenDayVisible() : Boolean
      {
         var _loc1_:int = int(DateManage.getInstance().getCheckedTime().dayUTC);
         if(m_passIndex == 1)
         {
            return _loc1_ == 2 || _loc1_ == 4 || _loc1_ == 6;
         }
         if(m_passIndex == 2)
         {
            return _loc1_ == 3 || _loc1_ == 5 || _loc1_ == 0;
         }
         return true;
      }
      
      private function updateModeLockState() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_mcLockVec.length)
         {
            if(m_mcLockVec[_loc1_])
            {
               m_mcLockVec[_loc1_].visible = !checkModelUnlock(_loc1_ + 1);
            }
            if(m_mcBgVec[_loc1_])
            {
               m_mcBgVec[_loc1_].gotoAndStop(m_modelIndex == _loc1_ + 1 ? 2 : 1);
            }
            _loc1_++;
         }
      }
      
      private function checkModelUnlock(param1:int) : Boolean
      {
         if(param1 <= 1)
         {
            return true;
         }
         return QiHunPassControl.getInstance().checkPrevModelPassFinished(m_passIndex,param1);
      }
      
      private function onFindTeam(param1:MouseEvent) : void
      {
         QiHunPassControl.getInstance().openFindPanel();
      }
      
      private function onCreatTeam(param1:MouseEvent) : void
      {
         if(QiHunPassControl.getInstance().m_chanllengCountToday <= 0)
         {
            prompt("挑战次数不足");
            return;
         }
         var _loc2_:int = QiHunPassControl.getInstance().m_currentAdId;
         RoomControl.getInstance().onCreatRoom(_loc2_);
      }
      
      private function onClickModelBtn(param1:MouseEvent) : void
      {
         var _loc2_:int = m_mcBtnVec.indexOf(MovieClip(param1.currentTarget));
         if(_loc2_ < 0)
         {
            return;
         }
         m_modelIndex = _loc2_ + 1;
         QiHunPassControl.getInstance().m_selectModelIndex = m_modelIndex;
         update();
      }
      
      private function onModelBtnOver(param1:MouseEvent) : void
      {
         var _loc2_:int = m_mcBtnVec.indexOf(MovieClip(param1.currentTarget));
         if(_loc2_ >= 0 && _loc2_ < m_mcBgVec.length && m_mcBgVec[_loc2_])
         {
            m_mcBgVec[_loc2_].gotoAndStop(2);
         }
      }
      
      private function onModelBtnOut(param1:MouseEvent) : void
      {
         var _loc2_:int = m_mcBtnVec.indexOf(MovieClip(param1.currentTarget));
         if(_loc2_ >= 0 && _loc2_ < m_mcBgVec.length && m_mcBgVec[_loc2_])
         {
            m_mcBgVec[_loc2_].gotoAndStop(m_modelIndex == _loc2_ + 1 ? 2 : 1);
         }
      }
      
      private function onJoinTeam(param1:MouseEvent) : void
      {
         if(QiHunPassControl.getInstance().m_chanllengCountToday <= 0)
         {
            prompt("挑战次数不足");
            return;
         }
         TeamHallSend.requestQuickMatch(QiHunPassControl.getInstance().m_currentAdId);
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunPassGridItem in m_itemVec)
         {
            _loc2_.refresh(param1);
         }
      }
   }
}

