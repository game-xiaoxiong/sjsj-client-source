package func.newOrbment
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.skill.OneOrbmentSkill;
   import uiComponent.text.F_label;
   
   public class NewOrbmentSkill
   {
      
      private var m_content:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_skillItems:Vector.<NewOrbmentSkillItem>;
      
      public function NewOrbmentSkill(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_skillItems = new Vector.<NewOrbmentSkillItem>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_skillItems.push(new NewOrbmentSkillItem(m_content["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnPrePage = m_content["fla_btnPageDown"] as SimpleButton;
         m_btnNextPage = m_content["fla_btnPageUp"] as SimpleButton;
         m_txtPage = new F_label(m_content["fla_textPage"] as TextField);
      }
      
      public function refresh() : void
      {
         var _loc2_:OneOrbmentSkill = null;
         var _loc5_:int = 0;
         var _loc3_:NewOrbmentPanelData = NewOrbmentControl.getInstance().panelData;
         var _loc7_:int = _loc3_.skillCurrentPage;
         var _loc4_:int = _loc3_.skillMaxPage;
         m_txtPage.text = _loc7_ + "/" + _loc4_;
         var _loc6_:int = int(m_skillItems.length);
         var _loc1_:Array = _loc3_.can_learn_skill;
         _loc1_.sort(compare);
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc2_ = _loc1_[(_loc7_ - 1) * _loc6_ + _loc5_];
            m_skillItems[_loc5_].resetData(_loc2_);
            _loc5_++;
         }
      }
      
      private function compare(param1:OneOrbmentSkill, param2:OneOrbmentSkill) : int
      {
         var _loc4_:int = param1.getSortIndex();
         var _loc3_:int = param2.getSortIndex();
         if(_loc4_ == _loc3_)
         {
            return param1.id - param2.id;
         }
         return _loc4_ - _loc3_;
      }
      
      public function addAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_skillItems.length)
         {
            m_skillItems[_loc1_].addAllListener();
            _loc1_++;
         }
      }
      
      public function removeAllEventListener() : void
      {
         var _loc1_:int = 0;
         m_btnPrePage.removeEventListener("click",onPrePage);
         m_btnNextPage.removeEventListener("click",onNextPage);
         _loc1_ = 0;
         while(_loc1_ < m_skillItems.length)
         {
            m_skillItems[_loc1_].removeAllListener();
            _loc1_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().changePage(11,-1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().changePage(11,1);
      }
   }
}

