package func.superEvolution
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import ui.commonComponent.CommonWindow;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.flow.AnimationFlowItem;
   
   public class SuperEvolutionSelectPanel extends CommonWindow
   {
      
      private var m_evolutionVec:Vector.<OneEvolutionSelect>;
      
      private var m_soulID:int;
      
      private var m_mcBg:MovieClip;
      
      private var m_type:int;
      
      private var m_typeArr:Array;
      
      public function SuperEvolutionSelectPanel(param1:int)
      {
         m_soulID = param1;
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcBg = m_mainView["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_evolutionVec = new Vector.<OneEvolutionSelect>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_evolutionVec.push(new OneEvolutionSelect(m_mainView["fla_mcEvolution" + (_loc1_ + 1)] as MovieClip,this.m_soulID,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         var _loc1_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         resourceName = _loc1_.swfName;
         mainViewClass = _loc1_.selectResource;
         m_type = _loc1_.type;
         m_typeArr = _loc1_.typeArr;
         this.exclusiveType = 1;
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
      
      private function update() : void
      {
         var _loc1_:int = 0;
         var _loc4_:AnimationFlowItem = null;
         var _loc2_:int = SuperEvolutionModule.getInstance().currentSlotId;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         if(!_loc3_ || !_loc3_.ball || SuperEvolutionModule.getInstance().checkIsEvolutionSoul(_loc3_.itemId) == false)
         {
            this.windowClose();
            return;
         }
         m_mcBg.gotoAndStop(m_type);
         if(_loc3_.ball.superEvolutionType != 0)
         {
            _loc1_ = int(_loc3_.ball.superEvolutionType);
            this.windowClose();
            SuperEvolutionModule.getInstance().openSkillPanel(_loc3_.itemId,_loc1_);
            _loc4_ = AnimationFactory.getMcAnimation("SuperEvolution_Animation_" + m_typeArr[_loc1_ - 1],new Point(0,0),Global.g_SceneManager.getLayer(9));
            _loc4_.start();
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_LIST_CHANGED"));
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("Soul_Skill_Change"));
         }
      }
   }
}

