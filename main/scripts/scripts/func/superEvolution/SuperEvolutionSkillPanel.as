package func.superEvolution
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   
   public class SuperEvolutionSkillPanel extends CommonWindow
   {
      
      private var m_soulID:int;
      
      private var m_type:int;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_textTotalCount:F_label;
      
      private var m_skillVec:Vector.<SkillEvolutionItem>;
      
      public function SuperEvolutionSkillPanel(param1:int, param2:int)
      {
         m_soulID = param1;
         m_type = param2;
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcBg = m_mainView["fla_maAvatar"];
         m_mcBg.gotoAndStop(1);
         m_mcProgress = m_mainView["fla_mcProgress"] as MovieClip;
         m_textTotalCount = new F_label(m_mainView["fla_textTotalCount"] as TextField);
         m_skillVec = new Vector.<SkillEvolutionItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_skillVec.push(new SkillEvolutionItem(m_mainView["fla_mcSkill" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1,m_soulID,this.m_type));
            _loc1_++;
         }
         m_mcProgress.stop();
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function updateGold(param1:LocalEvent) : void
      {
         this.updateSoulInfo();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         var _loc1_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         resourceName = _loc1_.swfName;
         mainViewClass = _loc1_.skillResource[this.m_type - 1];
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.updateSoulInfo();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.updateSoulInfo();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.updateSoulInfo();
      }
      
      private function updateSoulInfo() : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = SuperEvolutionModule.getInstance().currentSlotId;
         var _loc11_:SoulSlotData = SoulModel.getInstance().getSoul(_loc10_);
         if(!_loc11_ || !_loc11_.ball || SuperEvolutionModule.getInstance().checkIsEvolutionSoul(_loc11_.ball.itemId) == false || _loc11_.ball.superEvolutionType == 0)
         {
            PromptControl.getInstance().debugText("超进化武魂出错！");
            this.windowClose();
            return;
         }
         var _loc5_:SuperEvolutionCFG = SuperEvolutionModule.getInstance().getCFGByID(m_soulID);
         var _loc1_:OneEvolution = _loc5_.getEvolutionByIndex(_loc11_.ball.superEvolutionType);
         m_mcBg.gotoAndStop(_loc5_.type);
         var _loc6_:Boolean = false;
         var _loc4_:int = int(_loc1_.unlockSkill[0][1]);
         var _loc7_:int = SuperEvolutionModule.getInstance().getResById(_loc4_);
         this.m_textTotalCount.text = _loc7_.toString();
         var _loc2_:int = 6;
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            _loc3_ = int(_loc11_.ball.soulBallActiveSkill[_loc8_]);
            _loc9_ = int(_loc1_.activeSkills[_loc8_]);
            if(_loc6_)
            {
               m_skillVec[_loc8_].setData(_loc9_,2,_loc1_.unlockSkill[_loc8_]);
            }
            else if(checkIsLock(_loc3_,_loc9_))
            {
               _loc6_ = true;
               _loc2_ = _loc8_ + 2;
               m_skillVec[_loc8_].setData(_loc9_,1,_loc1_.unlockSkill[_loc8_]);
            }
            else
            {
               m_skillVec[_loc8_].setData(_loc3_,0,_loc1_.unlockSkill[_loc8_]);
            }
            _loc8_++;
         }
         m_mcProgress.gotoAndStop(_loc2_);
      }
      
      private function checkIsLock(param1:int, param2:int) : Boolean
      {
         if(param1 == param2)
         {
            return true;
         }
         return false;
      }
   }
}

