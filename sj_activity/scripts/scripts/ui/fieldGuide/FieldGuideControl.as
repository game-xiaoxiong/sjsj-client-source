package ui.fieldGuide
{
   import control.activity.IFieldGuide;
   import module.AbsModule;
   import module.ModuleManager;
   
   public class FieldGuideControl extends AbsModule implements IFieldGuide
   {
      
      private static var m_instance:FieldGuideControl;
      
      private var m_view:MainPanel;
      
      public function FieldGuideControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : FieldGuideControl
      {
         if(!m_instance)
         {
            m_instance = new FieldGuideControl();
         }
         return m_instance;
      }
      
      public function registered() : void
      {
         ModuleManager.getInstance().pushModule(IFieldGuide,m_instance);
      }
      
      public function openFieldGuidePanel() : void
      {
         super.openPanel();
         if(!this.m_view)
         {
            this.m_view = new MainPanel();
         }
         if(Boolean(this.m_view) && !this.m_view.isPopUp)
         {
            this.m_view.show();
         }
      }
      
      public function closeFieldGuidePanel() : void
      {
         super.closePanel();
         if(Boolean(this.m_view) && Boolean(this.m_view.isPopUp))
         {
            this.m_view.hide();
         }
      }
   }
}

