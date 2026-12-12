package ui.vip
{
   import control.gp.GPControl;
   import data.gp.GPGridData;
   import data.gp.GPLevelData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class GPPrivilege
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
      
      public function GPPrivilege(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_gridVec = new Vector.<GPRightGrid>();
         initPanel();
         m_GPTab.selectIndex = 1;
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_BtnPageDown = new F_button(m_content["fla_BtnPageDown"] as SimpleButton);
         m_BtnPageUp = new F_button(m_content["fla_BtnPageUp"] as SimpleButton);
         m_GPTab = new F_tabBar();
         m_GPTab.pushSimpleBtn(m_content["fla_btnGP1"] as SimpleButton,"GP1");
         m_GPTab.pushSimpleBtn(m_content["fla_btnGP2"] as SimpleButton,"GP2");
         m_GPTab.pushSimpleBtn(m_content["fla_btnGP3"] as SimpleButton,"GP3");
         m_GPTab.pushSimpleBtn(m_content["fla_btnGP4"] as SimpleButton,"GP4");
         m_GPTab.pushSimpleBtn(m_content["fla_btnGP5"] as SimpleButton,"GP5");
         m_GPTab.pushSimpleBtn(m_content["fla_btnGP6"] as SimpleButton,"GP6");
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            this.m_gridVec.push(new GPRightGrid(m_content["fla_mcGPRight" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_rightDescribe = new GPRightDescribe(m_content["fla_mcRightDescribe"] as MovieClip);
         m_GPTab.addEventListener("itemClick",onItemClick);
         m_BtnPageUp.addEventListener("click",onPageUp);
         m_BtnPageDown.addEventListener("click",onPageDown);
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
   }
}

