package ui.soul.soulForce
{
   import flash.events.EventDispatcher;
   
   public class RollAbilityControl extends EventDispatcher
   {
      
      private static var m_instance:RollAbilityControl;
      
      public static var g_currentSlotID:int;
      
      public static var g_itemId:int;
      
      public static var g_consumeptionTimes:int;
      
      public static var g_consumeptionTimes1:int;
      
      public static var g_highter:int;
      
      private var m_rollPanel:RollAbilityPanel;
      
      public function RollAbilityControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例，请使用getInstance获取！");
         }
      }
      
      public static function getInstance() : RollAbilityControl
      {
         if(!m_instance)
         {
            m_instance = new RollAbilityControl();
         }
         return m_instance;
      }
      
      public function openRollPanel() : void
      {
         if(!m_rollPanel)
         {
            m_rollPanel = new RollAbilityPanel();
         }
         if(!m_rollPanel.isPopUp)
         {
            m_rollPanel.show();
            m_rollPanel.move(250,0);
         }
      }
      
      public function refresh() : void
      {
         if(m_rollPanel && m_rollPanel.isPopUp)
         {
            m_rollPanel.refresh();
         }
      }
      
      public function closeRollPanel() : void
      {
         if(m_rollPanel && m_rollPanel.isPopUp)
         {
            m_rollPanel.hide();
         }
      }
      
      public function rollSoulForceResult(param1:int, param2:int) : void
      {
         if(m_rollPanel)
         {
            m_rollPanel.onRollResult(param1,param2);
         }
      }
   }
}

