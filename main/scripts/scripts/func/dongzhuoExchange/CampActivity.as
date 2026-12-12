package func.dongzhuoExchange
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.GodCampControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class CampActivity extends CommonWindow
   {
      
      private static var g_instance:CampActivity;
      
      private var m_btnGo:F_button;
      
      public function CampActivity(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public static function getInstance() : CampActivity
      {
         if(!g_instance)
         {
            g_instance = new CampActivity();
            g_instance.x = 170;
            g_instance.y = 30;
         }
         return g_instance;
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "CampActivityUI";
         mainViewClass = "SJ_Activity_Camp";
      }
      
      override protected function abs_initChildrenName() : void
      {
         m_btnGo = new F_button(m_mainView["fla_btnGo"]);
         initEvent();
      }
      
      private function initEvent() : void
      {
         if(m_btnGo == null)
         {
            return;
         }
         m_btnGo.addEventListener("click",onGo);
      }
      
      private function removeEvent() : void
      {
         m_btnGo.removeEventListener("click",onGo);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         GodCampControl.getInstance().openCurrentPanel();
         this.hide();
      }
      
      override public function show() : void
      {
         super.show();
         initEvent();
      }
      
      override public function hide() : void
      {
         super.hide();
         removeEvent();
      }
   }
}

