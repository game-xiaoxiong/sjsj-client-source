package func.nation.build
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.nation.UnitedNationsModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class UnitedNationsDonate
   {
      
      private var m_content:MovieClip;
      
      private var m_donateVec:Vector.<OneUnitedNationsDonateItem>;
      
      private var m_btnPageDown:F_button;
      
      private var m_btnPageUp:F_button;
      
      private var m_textPage:F_label;
      
      public function UnitedNationsDonate(param1:MovieClip)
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
         m_donateVec = new Vector.<OneUnitedNationsDonateItem>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_donateVec.push(new OneUnitedNationsDonateItem(m_content["fla_mcDonate" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
         m_btnPageDown.addEventListener("click",onPageDown);
         m_btnPageUp.addEventListener("click",onPageUp);
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().donatePageDown();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().donatePageUp();
      }
      
      public function refresh() : void
      {
         var _loc1_:OneUnitedNationsDonateItem = null;
         m_textPage.text = UnitedNationsModule.getInstance().donatePage + 1 + "/" + UnitedNationsModule.getInstance().donateMaxPage;
         for each(_loc1_ in m_donateVec)
         {
            _loc1_.refresh();
         }
      }
   }
}

