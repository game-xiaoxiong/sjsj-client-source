package func.chuochuowo.changeEnhance
{
   import data.propData.PropBaseData;
   import ui.newSoulSkill.SoulSkillControl;
   
   public class ChangeEnhanceControl
   {
      
      private static var m_instance:ChangeEnhanceControl;
      
      private var m_panel:ChangeEnhancePanel;
      
      public var m_item:PropBaseData;
      
      public function ChangeEnhanceControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         SoulSkillControl.getInstance().initCiTiaoCFG();
         SoulSkillControl.getInstance().initQualityCFG();
      }
      
      public static function getInstance() : ChangeEnhanceControl
      {
         if(!m_instance)
         {
            m_instance = new ChangeEnhanceControl();
         }
         return m_instance;
      }
      
      public function openPanel(param1:PropBaseData) : void
      {
         m_item = param1;
         if(!m_panel)
         {
            m_panel = new ChangeEnhancePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
   }
}

