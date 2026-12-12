package control.skill.state
{
   import control.KeyControl;
   import control.MessageControl;
   import control.player.me.KeyMoveMeControl;
   import data.GameData;
   import data.IroleData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import ui.loading.ReleaseBar;
   import ui.shortcut.ShortcutControl;
   
   public class StateSkillPrepareMe extends EventDispatcher implements IStateSkill
   {
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_prepareTime:int;
      
      private var m_prepareAction:int;
      
      public function StateSkillPrepareMe(param1:SkillData, param2:IroleData)
      {
         super();
         m_skillData = param1;
         m_roleData = param2;
         m_prepareTime = param1.prepareTime;
         m_prepareAction = param1.prepareAction;
      }
      
      public function start() : void
      {
         if(m_prepareTime <= 0)
         {
            dispatchEvent(new Event("complete"));
            return;
         }
         KeyControl.clearKeys();
         if(m_skillData && m_skillData.prepareAction > 0)
         {
            m_roleData.actID = m_skillData.prepareAction;
         }
         KeyMoveMeControl.getInstance().forceStopMeEventIfAutoWalking();
         MessageControl.getInstance().sendSkillPrepare(m_roleData,m_skillData);
         if(m_roleData.id == GameData.g_id)
         {
            ShortcutControl.getInstance().getShortcutView().lockTheKeyBar();
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_prepareTime -= param1;
         if(GameData.g_id == m_roleData.id)
         {
            ReleaseBar.getInstance().refreshBar(1,m_skillData.prepareTime - m_prepareTime,m_skillData.prepareTime,m_skillData.name);
         }
         if(m_prepareTime <= 0)
         {
            dispatchEvent(new Event("complete"));
         }
      }
      
      public function destroy() : void
      {
         if(m_roleData == null)
         {
            return;
         }
         if(m_roleData.id == GameData.g_id)
         {
            ShortcutControl.getInstance().getShortcutView().unLockTheKeyBar();
            ReleaseBar.getInstance().breakBar();
         }
         m_skillData = null;
         m_roleData = null;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

