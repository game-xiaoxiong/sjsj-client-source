package func.nation.build
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.nation.UnitedNationsModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class UnitedNationsContribute
   {
      
      private var m_content:MovieClip;
      
      private var m_contributeVec:Vector.<OneUnitedNationsContributeItem>;
      
      private var m_btnPageDown:F_button;
      
      private var m_btnPageUp:F_button;
      
      private var m_textPage:F_label;
      
      public function UnitedNationsContribute(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnPageDown = new F_button(m_content["fla_btnPageDown"] as SimpleButton);
         m_btnPageUp = new F_button(m_content["fla_btnPageUp"] as SimpleButton);
         m_textPage = new F_label(m_content["fla_textPage"] as TextField);
         m_contributeVec = new Vector.<OneUnitedNationsContributeItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_contributeVec.push(new OneUnitedNationsContributeItem(m_content["fla_mcContrubute" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_btnPageDown.addEventListener("click",onPageDown);
         m_btnPageUp.addEventListener("click",onPageUp);
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().contributePageDown();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().contributePageUp();
      }
      
      public function refresh() : void
      {
         var _loc1_:OneUnitedNationsContributeItem = null;
         m_textPage.text = UnitedNationsModule.getInstance().contributePage + 1 + "/" + UnitedNationsModule.getInstance().contributeMaxPage;
         for each(_loc1_ in m_contributeVec)
         {
            _loc1_.refresh();
         }
      }
   }
}

