package ui.soul.godSelected
{
   import cfg.Global;
   import control.TweenControl;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.soul.SoulControl;
   import wx.core.UIComponent;
   
   public class GodSelectedPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_weaponBag:WeaponGhostBag;
      
      private var m_weaponInfo:GodSelectedSoulInfo;
      
      private var m_weaponGhostReward:WeaponGhostReward;
      
      public function GodSelectedPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         super(param1,param2,1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "GodSelectedWeapon";
         m_className = "SJ_GodSelected_Weapon_MainView";
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         if(m_content["fla_mcPage"])
         {
            m_weaponBag = new WeaponGhostBag(m_content as MovieClip);
         }
         m_weaponInfo = new GodSelectedSoulInfo(m_content as MovieClip,m_weaponBag);
         resetAfterLoad();
         m_content.x = 150;
         m_content.y = 10;
         SoulControl.getInstance().enableGodSelectedWeapon(true);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!m_content)
         {
            return;
         }
         if(param1)
         {
            this.addInit();
         }
         else
         {
            this.removeInit();
         }
      }
      
      private function addInit() : void
      {
         if(!m_weaponInfo)
         {
            return;
         }
         if(m_weaponBag)
         {
            m_weaponBag.refreshAll();
            m_weaponInfo.refreshCurSoul();
            TweenControl.getInstance().addTween(m_weaponBag);
            Global.g_LocalEvents.addEventListener("WeaponGhostBagChange",onUpdateBag);
         }
         m_weaponInfo.refreshCurSoul();
         TweenControl.getInstance().addTween(m_weaponInfo);
         Global.g_LocalEvents.addEventListener("updatePackNum",onSoulChanged);
         if(m_btnClose)
         {
            m_btnClose.addEventListener("click",onBtnCloseClicked);
         }
      }
      
      public function removeInit() : void
      {
         if(m_weaponBag)
         {
            TweenControl.getInstance().removeTween(m_weaponBag);
            Global.g_LocalEvents.removeEventListener("WeaponGhostBagChange",onUpdateBag);
         }
         if(m_weaponInfo)
         {
            TweenControl.getInstance().removeTween(m_weaponInfo);
         }
         Global.g_LocalEvents.removeEventListener("updatePackNum",onSoulChanged);
         if(m_btnClose)
         {
            m_btnClose.removeEventListener("click",onBtnCloseClicked);
         }
      }
      
      private function onSoulChanged(param1:LocalEvent) : void
      {
         m_weaponInfo.refreshCurSoul();
      }
      
      private function onUpdateBag(param1:LocalEvent) : void
      {
         m_weaponBag.refreshAll();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function update() : void
      {
         if(!m_weaponInfo)
         {
            return;
         }
         if(m_weaponBag)
         {
            m_weaponBag.refreshAll();
            m_weaponInfo.refreshCurSoul();
         }
         m_weaponInfo.refreshCurSoul();
      }
   }
}

