package func.superEvolution
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.superEvolution.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SuperEvolutionHintPanel extends CommonWindow
   {
      
      private var m_soulID:int;
      
      private var m_btnConfirm:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_textHint:F_label;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_mcRewardVec:Vector.<F_absGrid>;
      
      private var m_type:int;
      
      private var m_typePanel:int;
      
      public function SuperEvolutionHintPanel(param1:int)
      {
         m_soulID = param1;
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         m_textHint = new F_label(m_mainView["fla_textHint"] as TextField);
         m_mcRewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_mcRewardVec.push(new F_absGrid(_loc1_,m_mainView["fla_mcReward" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_textHint.text = "还没配置";
         m_mcBackGround = m_mainView["fla_mcBackGround"] as MovieClip;
         m_mcBackGround.stop();
         m_btnConfirm.addEventListener("click",onConfirm);
         m_btnCancel.addEventListener("click",closeBtn_clickHandler);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         var _loc1_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         resourceName = _loc1_.swfName;
         mainViewClass = _loc1_.hintResource;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function setType(param1:int, param2:int) : void
      {
         m_type = param1;
         m_typePanel = param2;
         this.readyToUpdateWhenMainData();
      }
      
      private function update() : void
      {
         var _loc2_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         var _loc1_:OneEvolution = _loc2_.getEvolutionByIndex(m_type);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc1_.resReward[0]);
         if(_loc3_)
         {
            _loc3_.curHeapNum = _loc1_.resReward[1];
            m_mcRewardVec[0].addOrUpdateIcon(_loc3_);
         }
         _loc3_ = GameData.g_propList.getProp(5);
         _loc3_.curHeapNum = _loc1_.expReward;
         m_mcRewardVec[1].addOrUpdateIcon(_loc3_);
         m_mcBackGround.gotoAndStop(m_typePanel);
         this.m_textHint.text = "进化成【" + _loc1_.soulName + "】后将无法更换";
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("确认进化！！");
         Send.requestEvolveSoul(SuperEvolutionModule.getInstance().currentSlotId,m_type);
         this.windowClose();
      }
   }
}

