package ui.vip
{
   import cfg.Global;
   import control.data.DataSoulPalace;
   import control.gp.GPControl;
   import control.room.RoomControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.gp.GPGridData;
   import data.gp.GPLevelData;
   import data.soul.SoulModel;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class GPActiveView
   {
      
      private static const GRID_COUNT:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_GPTab:F_tabBar;
      
      private var m_BtnPageDown:F_button;
      
      private var m_BtnPageUp:F_button;
      
      private var m_gridVec:Vector.<GPRightGrid>;
      
      private var m_page:int;
      
      private var m_totalPage:int;
      
      private var m_rightDescribe:GPRightDescribe;
      
      public function GPActiveView(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_gridVec = new Vector.<GPRightGrid>();
         initName();
      }
      
      public function setTabIndex(param1:int) : void
      {
         m_GPTab.selectIndex = param1;
      }
      
      private function initName() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_BtnPageDown = new F_button(m_content["fla_BtnPageDown"] as SimpleButton);
         m_BtnPageUp = new F_button(m_content["fla_BtnPageUp"] as SimpleButton);
         m_GPTab = new F_tabBar();
         var _loc1_:int = GPControl.getInstance().myGPData.vipLevel;
         _loc3_ = 1;
         while(_loc3_ <= 12)
         {
            m_GPTab.pushSimpleBtn(m_content["fla_btn" + _loc3_] as SimpleButton,"GP" + _loc3_);
            _loc3_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            this.m_gridVec.push(new GPRightGrid(m_content["fla_mcGPRight" + _loc2_] as MovieClip));
            _loc2_++;
         }
         m_GPTab.addEventListener("itemClick",onItemClick);
         m_BtnPageUp.addEventListener("click",onPageUp);
         m_BtnPageDown.addEventListener("click",onPageDown);
         m_rightDescribe = new GPRightDescribe(m_content["fla_mcRightDescribe"] as MovieClip);
      }
      
      private function onClickAddTime(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.GainGP_Renew]));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_QUICK_LEVEL_UP"));
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         this.m_page = (this.m_page + 1) % this.m_totalPage;
         this.setVIPShow(this.m_GPTab.selectIndex);
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         this.m_page = (this.m_page + this.m_totalPage - 1) % this.m_totalPage;
         this.setVIPShow(this.m_GPTab.selectIndex);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_page = 0;
         setVIPShow(param1.index);
      }
      
      private function setVIPShow(param1:int) : void
      {
         var _loc5_:GPLevelData = null;
         var _loc3_:GPGridData = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         _loc5_ = GPControl.getInstance().getGPLevelData(param1);
         _loc4_ = 0;
         while(_loc4_ < 12)
         {
            m_gridVec[_loc4_].visible = false;
            _loc4_++;
         }
         if(_loc5_ == null)
         {
            this.m_totalPage = 1;
            this.m_BtnPageDown.visible = false;
            this.m_BtnPageUp.visible = false;
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < 17)
         {
            _loc3_ = _loc5_.getGridData(_loc4_);
            if(_loc3_ != null)
            {
               if(_loc2_ >= this.m_page * 12 && _loc2_ < (this.m_page + 1) * 12)
               {
                  m_gridVec[_loc2_ - this.m_page * 12].visible = true;
                  m_gridVec[_loc2_ - this.m_page * 12].setData(_loc3_);
               }
               _loc2_++;
            }
            _loc4_++;
         }
         this.m_totalPage = (_loc2_ - 1) / 12 + 1;
         if(this.m_totalPage == 1)
         {
            this.m_BtnPageDown.visible = false;
            this.m_BtnPageUp.visible = false;
         }
         else
         {
            this.m_BtnPageDown.visible = true;
            this.m_BtnPageUp.visible = true;
         }
         m_rightDescribe.setLevel(param1);
      }
      
      private function onClickDayReward(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("GET_DAY_REWARD"));
      }
      
      private function onClickWeekReward(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("GET_WEEK_REWARD"));
      }
      
      private function onClickToLevelUp(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间中不能使用GP升级功能");
            return;
         }
         if(!GameData.me.canGPLevelUp)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
            return;
         }
         GPControl.getInstance().closePanel();
         DataSoulPalace.getInstance().openLevelUp(SoulModel.getInstance().getCurSoulId());
         ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function get visible() : Boolean
      {
         return this.m_content.visible;
      }
   }
}

