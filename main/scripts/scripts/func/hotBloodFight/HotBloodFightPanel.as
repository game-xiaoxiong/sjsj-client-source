package func.hotBloodFight
{
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.soulChangePanel.SoulChangePanelControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class HotBloodFightPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcMonster:MovieClip;
      
      private var m_mcRefreshTime:MovieClip;
      
      private var m_txtRefreshTime:F_label;
      
      private var m_mcLock1:MovieClip;
      
      private var m_mcLock2:MovieClip;
      
      private var m_mcFight1:MovieClip;
      
      private var m_mcFight2:MovieClip;
      
      private var m_btnStart:SimpleButton;
      
      private var m_btnRank:SimpleButton;
      
      private var m_txtFightCount:F_label;
      
      private var m_txtHurts:F_label;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var magnifying:Number = 9999999999;
      
      private var m_mcRank:MovieClip;
      
      private var m_mcBgState:MovieClip;
      
      private var m_btnSoul:SimpleButton;
      
      public function HotBloodFightPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mcMonster = m_mainView["fla_mcMonster"];
         m_mcMonster.gotoAndStop(1);
         m_mcRefreshTime = m_mainView["fla_mcRefreshTime"];
         m_mcRefreshTime.visible = false;
         m_txtRefreshTime = new F_label(m_mcRefreshTime["fla_txtRefreshTime"]);
         m_txtRefreshTime.text = "";
         m_mcLock1 = m_mainView["fla_mcLock1"];
         m_mcLock1.gotoAndStop(1);
         m_mcLock2 = m_mainView["fla_mcLock2"];
         m_mcLock2.gotoAndStop(1);
         m_mcFight1 = m_mainView["fla_mcCanFight1"];
         m_mcFight2 = m_mainView["fla_mcCanFight2"];
         m_btnStart = m_mainView["fla_btnStart"];
         m_btnStart.addEventListener("click",onStart);
         m_btnRank = m_mainView["fla_btnRank"];
         m_btnRank.addEventListener("click",onRank);
         m_txtFightCount = new F_label(m_mainView["fla_txtFightCount"]);
         m_txtFightCount.text = "挑战次数:0/0";
         m_txtHurts = new F_label(m_mainView["fla_txtHurts"]);
         m_txtHurts.text = "0";
         m_txtHurts.bold = true;
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(100);
         m_mcPercentage = m_mainView["fla_mcProgress"]["fla_mcPercentage"];
         m_mcPercentage.text = "HP:" + this.magnifying;
         m_mcRank = m_mainView["fla_mcRank"];
         m_mcRank.gotoAndStop(1);
         m_mcRank.visible = false;
         m_mcBgState = m_mainView["fla_mcBgState"]["fla_mState"];
         m_btnSoul = m_mainView["fla_btnSoul"];
         m_btnSoul.addEventListener("click",onSoul);
         if(GameData.g_isClassicMode)
         {
            m_mcBgState.gotoAndStop(1);
            (m_mainView["fla_btnClose"] as SimpleButton).x = 299.5;
            m_btnRank.x = 298;
            m_btnSoul.visible = false;
         }
         else
         {
            m_mcBgState.gotoAndStop(2);
            (m_mainView["fla_btnClose"] as SimpleButton).x = 10;
            m_btnRank.x = 10;
            m_btnSoul.visible = true;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HotBloodFightPanel";
         mainViewClass = "SJ_HotBloodFight_Mc";
         exclusiveType = 2;
         hasMask = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onSoul(param1:MouseEvent) : void
      {
         SoulChangePanelControl.getInstance().openPanel();
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(HotBloodFightControl.getInstance().m_fightCount == 0)
         {
            return;
         }
         RoomControl.getInstance().requestAccessToOnePass(181441);
         this.hide();
      }
      
      private function onRank(param1:MouseEvent) : void
      {
         HotBloodFightControl.getInstance().openRankPanel();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_mcMonster.gotoAndStop(this.m_currentPage);
         m_txtFightCount.text = "挑战次数:" + HotBloodFightControl.getInstance().m_fightCount + "/2";
         m_txtHurts.text = HotBloodFightControl.getInstance().m_maxHurts;
         var _loc2_:int = 0;
         var _loc4_:String = GameData.me.name;
         var _loc1_:Array = HotBloodFightControl.getInstance().m_rankList;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(_loc4_ == _loc1_[_loc3_][1])
            {
               _loc2_ = _loc3_ + 1;
            }
            _loc3_++;
         }
         if(_loc2_ > 0 && _loc2_ < 4)
         {
            m_mcRank.gotoAndStop(_loc2_);
            m_mcRank.visible = true;
         }
         else
         {
            m_mcRank.visible = false;
         }
         this.refreshTime();
      }
      
      public function refreshTime() : void
      {
         var _loc3_:Number = Number(HotBloodFightControl.getInstance().m_hp);
         m_mcPercentage.text = "HP:" + _loc3_;
         var _loc2_:int = _loc3_ / this.magnifying * 100;
         m_mcProgress.gotoAndStop(_loc2_);
         if(HotBloodFightControl.getInstance().isLockTigerPass())
         {
            m_tabBar.setButtonGrey(1,true);
            m_mcLock1.gotoAndStop(1);
            m_mcFight1.visible = false;
            m_mcMonster.filters = null;
         }
         else
         {
            m_tabBar.setButtonGrey(1,false);
            m_mcLock1.gotoAndStop(2);
            m_mcFight1.visible = !HotBloodFightControl.getInstance().isRefreshingMonster();
            if(HotBloodFightControl.getInstance().isRefreshingMonster())
            {
               m_mcMonster.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_mcMonster.filters = null;
            }
         }
         if(HotBloodFightControl.getInstance().isLockDragonPass())
         {
            m_tabBar.setButtonGrey(2,true);
            m_mcLock2.gotoAndStop(1);
            m_mcFight2.visible = false;
            m_mcMonster.filters = null;
         }
         else
         {
            m_tabBar.setButtonGrey(2,false);
            m_mcLock2.gotoAndStop(2);
            m_mcFight2.visible = !HotBloodFightControl.getInstance().isRefreshingMonster();
            if(HotBloodFightControl.getInstance().isRefreshingMonster())
            {
               m_mcMonster.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_mcMonster.filters = null;
            }
         }
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = HotBloodFightControl.getInstance().m_nextRefreshTime - _loc4_;
         m_txtRefreshTime.text = _loc1_;
         m_btnStart.filters = null;
         m_btnStart.mouseEnabled = true;
         m_btnStart.enabled = true;
         m_mcProgress.visible = true;
         m_mcRefreshTime.visible = HotBloodFightControl.getInstance().isRefreshingMonster();
         if(this.m_currentPage == 1 && HotBloodFightControl.getInstance().isLockTigerPass())
         {
            m_btnStart.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnStart.mouseEnabled = false;
            m_btnStart.enabled = false;
            m_mcProgress.visible = false;
            m_mcRefreshTime.visible = false;
         }
         if(this.m_currentPage == 2 && HotBloodFightControl.getInstance().isLockDragonPass())
         {
            m_btnStart.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnStart.mouseEnabled = false;
            m_btnStart.enabled = false;
            m_mcProgress.visible = false;
            m_mcRefreshTime.visible = false;
         }
         if(HotBloodFightControl.getInstance().isRefreshingMonster())
         {
            m_btnStart.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnStart.mouseEnabled = false;
            m_btnStart.enabled = false;
            m_mcProgress.visible = false;
         }
      }
   }
}

