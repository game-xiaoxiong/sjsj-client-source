package ui.vip
{
   import control.gp.GPControl;
   import control.gp.protocal.GPOpenRewardSend;
   import data.GameData;
   import data.gp.GPLevelData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public class GPNewPanel extends CommonWindow
   {
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_playerHolder:MovieClip;
      
      private var m_txtLevelUpSpeed:F_label;
      
      private var m_txtAvailableTime:F_label;
      
      private var m_txtNextLevelTime:F_label;
      
      private var m_txtPlayerName:F_playerName;
      
      private var m_btnOpenGP:SimpleButton;
      
      private var m_powerBar:GPPowerBar;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcTabPage:GPPanelTabPage;
      
      private var m_mcCurIcon:MovieClip;
      
      public function GPNewPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mcCurIcon = m_mainView["fla_mcCurGPIcon"];
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconVisible(false);
         m_playerFashion.reset(GameData.me);
         m_playerHolder = m_mainView["fla_mcPlayerHead"]["fla_mcPlayerHeadHolder"];
         m_playerHolder.addChild(m_playerFashion);
         m_txtLevelUpSpeed = new F_label(m_mainView["fla_textLevelUpSpeed"]);
         m_txtAvailableTime = new F_label(m_mainView["fla_textAvailableTime"]);
         m_txtNextLevelTime = new F_label(m_mainView["fla_textNextLevelTime"]);
         m_txtLevelUpSpeed.bold = true;
         m_txtAvailableTime.bold = true;
         m_txtNextLevelTime.bold = true;
         m_btnOpenGP = m_mainView["fla_btnAddLastTime"];
         m_btnOpenGP.addEventListener("click",onOpenGP);
         m_tabBar = new F_tabBar();
         var _loc1_:int = GPControl.getInstance().myGPData.vipLevel;
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            m_tabBar.pushSimpleBtn(m_mainView["fla_btn" + _loc2_]);
            _loc2_++;
         }
         m_mcTabPage = new GPPanelTabPage(m_mainView["fla_mcTabPage"],this,0);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_powerBar = new GPPowerBar(m_mainView["fla_mcLevelPowerShow"] as MovieClip);
         m_txtPlayerName = new F_playerName(m_mainView["fla_textPlayerName"] as TextField);
         m_txtPlayerName.showFrame = true;
      }
      
      private function onOpenGP(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         GPControl.getInstance().selectedGpLevel = _loc2_;
         m_mcTabPage.resetByGPLevel(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewGpPanel";
         mainViewClass = "NewGpPanel_Mainview_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      private function unFilterBtn() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_tabBar.buttons.length)
         {
            m_tabBar.buttons[_loc1_].button.filters = null;
            _loc1_++;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc3_:int = 0;
         var _loc5_:GPLevelData = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         super.updateWhenMainDataChange();
         this.m_txtPlayerName.update(GameData.me);
         unFilterBtn();
         var _loc1_:int = GPControl.getInstance().myGPData.vipLevel;
         if(_loc1_ > 0)
         {
            m_tabBar.buttons[_loc1_ - 1].button.filters = [new GlowFilter(16711680,1,20,20,2,2)];
         }
         m_mcCurIcon.gotoAndStop(_loc1_ + 1);
         if(!GPControl.getInstance().IAmGP)
         {
            this.m_mcCurIcon.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_mcCurIcon.filters = null;
         }
         if(GPControl.getInstance().myGPData.hasYearCard)
         {
            _loc6_ = 15;
         }
         else
         {
            _loc6_ = 10;
         }
         if(GPControl.getInstance().myGPData.vipStatus != 3)
         {
            this.m_txtLevelUpSpeed.visible = true;
            this.m_txtLevelUpSpeed.htmlText = "<b><font color=\'#000000\' size=\'12\'>升级速度:" + _loc6_ + "电能/天</font></b>";
         }
         else
         {
            this.m_txtLevelUpSpeed.visible = false;
         }
         if(_loc1_ >= 12)
         {
            this.m_txtNextLevelTime.htmlText = "<b><font color=\'#000000\' size=\'12\'>已经到达最高级</font></b>";
            _loc4_ = 0;
         }
         else if(_loc1_ > 0)
         {
            _loc5_ = GPControl.getInstance().getGPLevelData(_loc1_ + 1);
            _loc4_ = _loc5_.power - GPControl.getInstance().myGPData.vipPower;
            _loc2_ = (_loc4_ - 1) / _loc6_ + 1;
            this.m_txtNextLevelTime.htmlText = "<b><font color=\'#000000\' size=\'12\'>到下一级时间:" + _loc2_ + "天</font></b>";
         }
         else if(_loc1_ == 0)
         {
            this.m_txtNextLevelTime.htmlText = "<b><font color=\'#000000\' size=\'12\'>开通GP，享受GP特权</font></b>";
         }
         else
         {
            this.m_txtNextLevelTime.htmlText = "<b><font color=\'#000000\' size=\'12\'>正在GP体验</font></b>";
            _loc4_ = 0;
         }
         if(GPControl.getInstance().IAmGP)
         {
            if(GPControl.getInstance().myGPData.vipDays <= 3)
            {
               this.m_txtAvailableTime.htmlText = "<b><font color=\'#ff0000\' size=\'12\'>GP剩余时间:" + GPControl.getInstance().myGPData.vipDays + "天</font></b>";
            }
            else
            {
               this.m_txtAvailableTime.htmlText = "<b><font color=\'#000000\' size=\'12\'>GP剩余时间:" + GPControl.getInstance().myGPData.vipDays + "天</font></b>";
            }
         }
         else if(GameData.me.vipStatus == 2)
         {
            this.m_txtAvailableTime.htmlText = "<b><font color=\'#FF0000\' size=\'12\'>有效期: 已过期</font></b>";
            this.m_txtLevelUpSpeed.htmlText = "<b><font color=\'#000000\' size=\'12\'>GP过期，暂停升级</font></b>";
         }
         else
         {
            this.m_txtAvailableTime.htmlText = "<b><font color=\'#FF0000\' size=\'12\'></font></b>";
            this.m_txtLevelUpSpeed.htmlText = "<b><font color=\'#000000\' size=\'12\'></font></b>";
         }
         m_powerBar.setPower(GPControl.getInstance().myGPData.vipPower);
         m_powerBar.setNextPower(_loc4_);
         m_mcTabPage.readyToUpdate();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_playerFashion.reset(GameData.me);
         GPOpenRewardSend.request_get_vip_open_data();
         var _loc1_:int = GPControl.getInstance().myGPData.vipLevel;
         _loc1_ = int(_loc1_ == 0 ? 1 : _loc1_);
         m_tabBar.selectIndex = _loc1_;
      }
   }
}

