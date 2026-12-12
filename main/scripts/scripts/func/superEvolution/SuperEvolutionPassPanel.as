package func.superEvolution
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class SuperEvolutionPassPanel extends CommonWindow
   {
      
      private var m_soulID:int;
      
      private var m_btnNormalPassLvBu:F_button;
      
      private var m_btnNormalPassMaChao:F_button;
      
      private var m_btnNormalPassDianWei:F_button;
      
      private var m_passVec:Vector.<OnePassItem>;
      
      private var m_type:int;
      
      private var m_typeArr:Array;
      
      public function SuperEvolutionPassPanel(param1:int)
      {
         m_soulID = param1;
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnNormalPassLvBu = new F_button(m_mainView["fla_btnNormalPassLvBu"] as SimpleButton);
         m_btnNormalPassMaChao = new F_button(m_mainView["fla_btnNormalPassMaChao"] as SimpleButton);
         m_btnNormalPassDianWei = new F_button(m_mainView["fla_btnNormalPassDianWei"] as SimpleButton);
         m_passVec = new Vector.<OnePassItem>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_passVec.push(new OnePassItem(m_mainView["fla_mcPass" + (_loc1_ + 1)] as MovieClip,this.m_soulID,m_typeArr[_loc1_]));
            _loc1_++;
         }
         m_btnNormalPassMaChao.addEventListener("click",onClickMaChao);
         m_btnNormalPassLvBu.addEventListener("click",onClickLvBu);
         m_btnNormalPassDianWei.addEventListener("click",onClickDianWei);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         var _loc1_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         resourceName = _loc1_.swfName;
         mainViewClass = _loc1_.passResource;
         m_typeArr = _loc1_.typeArr;
         m_type = _loc1_.type;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateProgress();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateProgress();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateProgress();
      }
      
      private function updateProgress() : void
      {
         var _loc1_:int = 0;
         m_btnNormalPassLvBu.visible = false;
         m_btnNormalPassMaChao.visible = false;
         m_btnNormalPassDianWei.visible = false;
         switch(m_type - 1)
         {
            case 0:
               m_btnNormalPassMaChao.visible = true;
               break;
            case 1:
               m_btnNormalPassLvBu.visible = true;
               break;
            case 2:
               m_btnNormalPassDianWei.visible = true;
         }
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_passVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function onClickMaChao(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(212501);
      }
      
      private function onClickLvBu(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(212601);
      }
      
      private function onClickDianWei(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(200731);
      }
   }
}

