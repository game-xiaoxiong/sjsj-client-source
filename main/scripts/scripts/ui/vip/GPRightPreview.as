package ui.vip
{
   import control.gp.GPControl;
   import flash.display.MovieClip;
   import func.GPTimeOver.GPTimeOverControl;
   import ui.commonComponent.CommonWindow;
   
   public class GPRightPreview extends CommonWindow
   {
      
      private static var g_instance:GPRightPreview;
      
      private var m_subContinuePanel:GPContinuePanel;
      
      private var m_mcBg:MovieClip;
      
      private var m_type:int = 1;
      
      private var m_showResearch:Boolean = false;
      
      private var m_subPanel:GPActiveView;
      
      public function GPRightPreview()
      {
         if(!g_instance)
         {
            super(null);
            return;
         }
         throw new Error("单利 ");
      }
      
      public static function getInstance() : GPRightPreview
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GPRightPreview();
         return g_instance;
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         super.readyToUpdateWhenMainData(rest);
         if(rest.length > 0)
         {
            m_type = rest[0];
            m_showResearch = rest[1];
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_subPanel = new GPActiveView(m_mainView["fla_mcRight"]);
         m_subContinuePanel = new GPContinuePanel(m_mainView["fla_mcContinue"],this,0);
         m_mcBg = m_mainView["fla_mcBg"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewGpPanel";
         mainViewClass = "NewGpPanel_GPInfo_Mc";
         hasMask = true;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         if(m_showResearch)
         {
            GPTimeOverControl.getInstance().openResearchPanel();
            m_showResearch = false;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         switch(m_type - 1)
         {
            case 0:
               m_subContinuePanel.content.visible = false;
               m_mcBg.y = 207;
               m_mcBg.height = 355;
               break;
            case 1:
               m_subContinuePanel.content.visible = true;
               m_mcBg.y = 0;
               m_mcBg.height = 560;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_subContinuePanel.abs_update();
         var _loc1_:int = GPControl.getInstance().myGPData.vipLevel;
         _loc1_ = int(_loc1_ == 0 ? 1 : _loc1_);
         m_subPanel.setTabIndex(_loc1_);
      }
   }
}

