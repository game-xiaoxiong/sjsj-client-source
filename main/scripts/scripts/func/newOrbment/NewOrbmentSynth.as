package func.newOrbment
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OneOrbmentSynth;
   import func.orbment.OrbmentConfig;
   import uiComponent.text.F_label;
   
   public class NewOrbmentSynth
   {
      
      private var m_content:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_synthItems:Vector.<NewOrbmentSynthItem>;
      
      public function NewOrbmentSynth(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_synthItems = new Vector.<NewOrbmentSynthItem>();
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            m_synthItems.push(new NewOrbmentSynthItem(m_content["fla_mcStoneItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPrePage = m_content["fla_btnPageDown"] as SimpleButton;
         m_btnNextPage = m_content["fla_btnPageUp"] as SimpleButton;
         m_txtPage = new F_label(m_content["fla_textPage"] as TextField);
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc1_:OneOrbmentSynth = null;
         var _loc5_:int = NewOrbmentControl.getInstance().panelData.synthCurrentPage;
         var _loc2_:int = NewOrbmentControl.getInstance().panelData.synthMaxPage;
         m_txtPage.text = _loc5_ + "/" + _loc2_;
         var _loc4_:int = int(m_synthItems.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc1_ = OrbmentConfig.getInstance().getLv1SynthById((_loc5_ - 1) * _loc4_ + _loc3_,NewOrbmentControl.getInstance().panelData.synthKind);
            m_synthItems[_loc3_].resetData(_loc1_);
            _loc3_++;
         }
      }
      
      public function addAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_synthItems.length)
         {
            m_synthItems[_loc1_].addAllListener();
            _loc1_++;
         }
      }
      
      public function removeAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnPrePage.removeEventListener("click",onPrePage);
         m_btnNextPage.removeEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_synthItems.length)
         {
            m_synthItems[_loc1_].removeAllListener();
            _loc1_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().changePage(14,-1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().changePage(14,1);
      }
   }
}

