package debuge.newstoryediter
{
   public class NewStoryEditerControl
   {
      
      private static var m_instance:NewStoryEditerControl;
      
      private var m_animationEditer:NewStoryPanel;
      
      public function NewStoryEditerControl()
      {
         super();
      }
      
      public static function getInstance() : NewStoryEditerControl
      {
         if(!m_instance)
         {
            m_instance = new NewStoryEditerControl();
         }
         return m_instance;
      }
      
      public function openAnimationEditer() : void
      {
         if(!m_animationEditer)
         {
            m_animationEditer = new NewStoryPanel();
         }
         if(!m_animationEditer.isPopUp)
         {
            m_animationEditer.show();
         }
      }
      
      public function onUpdateStoryStep(param1:int) : void
      {
         if(m_animationEditer != null)
         {
            m_animationEditer.updateConte(param1);
         }
      }
      
      public function onUpdateAction(param1:String) : void
      {
         if(m_animationEditer != null)
         {
            m_animationEditer.updateActionEditor(param1);
         }
      }
      
      public function onUpdateActionContent(param1:int) : void
      {
         if(m_animationEditer != null)
         {
            m_animationEditer.updateActionContent(param1);
         }
      }
      
      public function onUpdateXMLContent(param1:String) : void
      {
         if(m_animationEditer != null)
         {
            m_animationEditer.showXMLcontent(param1);
         }
      }
   }
}

