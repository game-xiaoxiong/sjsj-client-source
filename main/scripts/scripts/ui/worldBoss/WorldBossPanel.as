package ui.worldBoss
{
   import control.worldBoss.WorldBossControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class WorldBossPanel extends CommonWindow
   {
      
      private var m_boss:WorldBossItem;
      
      public function WorldBossPanel()
      {
         super();
         hasMask = true;
      }
      
      private function initListener() : void
      {
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function abs_initChildrenName() : void
      {
         m_mainView.x = 430;
         m_mainView.y = 120;
         super.abs_initChildrenName();
         m_boss = new WorldBossItem(m_mainView["fla_mcWorldBoss1"] as MovieClip,m_mainView["fla_mcTomb1"] as MovieClip);
         WorldBossControl.getInstance().getBossInfo();
         m_boss.addEventListener("MOUSE_CLICK",onClick);
         initListener();
         addElement(m_mainView);
      }
      
      public function onClick(param1:Event) : void
      {
         WorldBossControl.getInstance().onClick(null);
      }
      
      public function getBossPanel() : WorldBossItem
      {
         return m_boss;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         m_layer = 7;
         isExclusive = false;
         resourceName = "MainUI_RES";
         mainViewClass = "SJ_ZhanGui_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         if(this.m_boss)
         {
            WorldBossControl.getInstance().refresh();
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         if(this.m_boss)
         {
            WorldBossControl.getInstance().refresh();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(this.m_boss)
         {
            WorldBossControl.getInstance().refresh();
         }
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
      }
   }
}

