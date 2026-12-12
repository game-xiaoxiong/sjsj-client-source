package ui.steel
{
   import flash.display.MovieClip;
   
   public class SteelController
   {
      
      private static var m_instance:SteelController;
      
      private var m_makesteel:MakerHammerPanle;
      
      private var m_showHammerNum:HammerNumView;
      
      public function SteelController()
      {
         super();
      }
      
      public static function get instance() : SteelController
      {
         if(m_instance == null)
         {
            m_instance = new SteelController();
         }
         return m_instance;
      }
      
      public function onOpenMakeSteel() : void
      {
         if(m_makesteel == null)
         {
            m_makesteel = new MakerHammerPanle();
         }
         m_makesteel.show();
      }
      
      public function onUpdatePanel() : void
      {
         if(m_makesteel == null)
         {
            return;
         }
         m_makesteel.updateData();
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         m_showHammerNum = new HammerNumView(param1);
         onUpdateShowHammerNum();
      }
      
      public function onUpdateShowHammerNum() : void
      {
         if(m_showHammerNum != null)
         {
            m_showHammerNum.onUpdateData();
         }
      }
   }
}

