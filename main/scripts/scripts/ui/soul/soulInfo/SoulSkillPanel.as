package ui.soul.soulInfo
{
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_tabBar;
   
   public class SoulSkillPanel extends F_displayPlugin
   {
      
      private var m_mainView:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_activeSkillView:ActiveSkillView;
      
      private var m_passiveSkillView:PassiveSkillView;
      
      public function SoulSkillPanel(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_activeSkillView = new ActiveSkillView(m_mainView["fla_mcActiveSkillView"]);
         m_passiveSkillView = new PassiveSkillView(m_mainView["fla_mcPassiveSkillView"]);
         m_passiveSkillView.visible = false;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnActive"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPassive"]);
         m_tabBar.selectIndex = 1;
         m_tabBar.addEventListener("itemClick",onTabBarClick);
      }
      
      public function openInit() : void
      {
         m_tabBar.selectIndex = 1;
         m_activeSkillView.update(SoulModel.getInstance().curShowSoul);
      }
      
      private function onTabBarClick(param1:Event) : void
      {
         m_activeSkillView.visible = false;
         m_passiveSkillView.visible = false;
         switch(int(m_tabBar.selectIndex) - 1)
         {
            case 0:
               m_activeSkillView.visible = true;
               m_activeSkillView.update(SoulModel.getInstance().curShowSoul);
               break;
            case 1:
               m_passiveSkillView.visible = true;
               m_passiveSkillView.openInit();
         }
      }
   }
}

