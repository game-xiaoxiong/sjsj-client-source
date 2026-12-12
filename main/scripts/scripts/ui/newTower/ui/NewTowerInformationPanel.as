package ui.newTower.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.data.InformationConfigData;
   import uiComponent.text.F_label;
   
   public class NewTowerInformationPanel extends CommonWindow
   {
      
      private var m_mcImage:MovieClip;
      
      private var m_txtInformation:F_label;
      
      private var m_clueId:int;
      
      public function NewTowerInformationPanel()
      {
         super();
      }
      
      public function get clueId() : int
      {
         return m_clueId;
      }
      
      public function set clueId(param1:int) : void
      {
         m_clueId = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcImage = m_mainView["fla_mcImage"];
         m_txtInformation = new F_label(m_mainView["fla_txtInformation"]);
         m_txtInformation.bold = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTowerInformation";
         mainViewClass = "NewTowerInformation_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mcImage.gotoAndStop(m_clueId);
         m_txtInformation.text = InformationConfigData.getInstance().getDataItem(m_clueId).information;
      }
   }
}

