package func.dongzhuoExchange
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import module.ModuleManager;
   import module.StaticModule;
   import uiComponent.button.F_button;
   
   public class TravelerInfo
   {
      
      private var m_mcView:MovieClip;
      
      private var m_btnGo:F_button;
      
      public function TravelerInfo(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_btnGo = new F_button(m_mcView["fla_btnCatchSoul"]);
      }
      
      private function onClick(param1:Event) : void
      {
         TravelerActivity.getInstance().hide();
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_mcView.visible = param1;
         if(param1)
         {
            m_btnGo.addEventListener("click",onClick);
         }
         else
         {
            m_btnGo.removeEventListener("click",onClick);
         }
      }
   }
}

