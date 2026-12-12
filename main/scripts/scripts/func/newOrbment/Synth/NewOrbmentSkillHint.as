package func.newOrbment.Synth
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import func.newOrbment.NewOrbmentPointItem;
   import func.orbment.OrbmentModule;
   import func.orbment.skill.OneOrbmentSkill;
   import func.orbment.skill.OrbmentSkillConfig;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class NewOrbmentSkillHint extends F_window
   {
      
      private var m_mcLearnSkill:MovieClip;
      
      private var m_mcUpgradeSkill:MovieClip;
      
      private var m_learnSkill:NewOrbmentSkillInfo;
      
      private var m_originalSkill:NewOrbmentSkillInfo;
      
      private var m_upgradeSkill:NewOrbmentSkillInfo;
      
      private var m_upgradeType:F_label;
      
      private var m_pointVec:Vector.<NewOrbmentPointItem>;
      
      private var m_PointTips:Vector.<F_itemTip>;
      
      private var m_currentTargetId:int;
      
      public function NewOrbmentSkillHint()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         moveable = true;
         this.x = 330;
         this.y = 125;
         this.layer = 9;
         m_resourceList = ["OrbmentPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SkillHint_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         m_mcLearnSkill = m_mainView["fla_mcLearnSkill"] as MovieClip;
         m_mcUpgradeSkill = m_mainView["fla_mcUpgradeSkill"] as MovieClip;
         m_learnSkill = new NewOrbmentSkillInfo(m_mcLearnSkill);
         m_originalSkill = new NewOrbmentSkillInfo(m_mcUpgradeSkill["fla_mcOriginalSkill"] as MovieClip);
         m_upgradeSkill = new NewOrbmentSkillInfo(m_mcUpgradeSkill["fla_mcUpgradeSkill"] as MovieClip);
         m_upgradeType = new F_label(m_mainView["fla_txtType"] as TextField);
         m_pointVec = new Vector.<NewOrbmentPointItem>();
         m_PointTips = new Vector.<F_itemTip>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = m_mainView["fla_mcPointItem" + _loc2_] as MovieClip;
            m_pointVec.push(new NewOrbmentPointItem(_loc1_));
            m_PointTips.push(new F_itemTip(_loc1_));
            _loc2_++;
         }
      }
      
      public function setTargetId(param1:int) : void
      {
         this.m_currentTargetId = param1;
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc1_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:* = 0;
         var _loc9_:SoulSlotData = null;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         if(!isPopUp || !m_loadCompleted)
         {
            return;
         }
         var _loc2_:OneOrbmentSkill = OrbmentSkillConfig.getInstance().getOneOrbmentSkillById(m_currentTargetId);
         if(_loc2_)
         {
            _loc1_ = _loc2_.attrList;
            _loc7_ = int(_loc1_.length);
            _loc3_ = 0;
            _loc6_ = 0;
            while(_loc6_ < _loc7_)
            {
               if(_loc1_[_loc6_] && _loc1_[_loc6_] > 0)
               {
                  if(_loc2_.bestLine)
                  {
                     m_PointTips[_loc3_].tipContent = "星魂技能所需星点：\n" + OrbmentModule.STONE_LIMIT_NAME[_loc6_] + "x" + _loc1_[_loc6_];
                     m_pointVec[_loc3_++].setTypeAndCountAndOwn(_loc6_,_loc1_[_loc6_],_loc2_.bestLine[_loc6_]);
                  }
                  else
                  {
                     m_pointVec[_loc3_++].setTypeAndCountAndOwn(_loc6_,_loc1_[_loc6_],0);
                  }
               }
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               m_pointVec[_loc6_].x = 186 + ((_loc6_ << 1) - _loc3_) * 36;
               _loc6_++;
            }
            _loc6_ = _loc3_;
            while(_loc6_ < 3)
            {
               m_pointVec[_loc6_].setTypeAndCountAndOwn(1,0,0);
               _loc6_++;
            }
            if(m_currentTargetId % 10 == 1)
            {
               m_mcLearnSkill.visible = true;
               m_learnSkill.resetData(m_currentTargetId);
               m_mcUpgradeSkill.visible = false;
               m_upgradeType.text = "学习技能单链上的星点要求";
            }
            else
            {
               m_mcLearnSkill.visible = false;
               m_mcUpgradeSkill.visible = true;
               m_originalSkill.resetData(m_currentTargetId - 1);
               m_upgradeSkill.resetData(m_currentTargetId);
               if(NewOrbmentControl.getInstance().getCanAwakeSkillIdById(m_currentTargetId))
               {
                  _loc9_ = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
                  _loc4_ = _loc9_.ball.awakeSkillIdList;
                  _loc8_ = m_currentTargetId - 1;
                  if(_loc4_.length > 0)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < _loc4_.length)
                     {
                        if(_loc8_ == 25300203 || _loc8_ == 25600202)
                        {
                           if(int(_loc8_ + 3) == _loc4_[_loc5_])
                           {
                              m_originalSkill.resetData(m_currentTargetId - 1);
                              m_upgradeSkill.resetData(m_currentTargetId + 2);
                           }
                        }
                        else if(int(_loc8_ + 2) == _loc4_[_loc5_])
                        {
                           m_originalSkill.resetData(m_currentTargetId - 1);
                           m_upgradeSkill.resetData(m_currentTargetId + 1);
                        }
                        _loc5_++;
                     }
                  }
               }
               m_upgradeType.text = "升级技能单链上的星点要求";
            }
         }
         else
         {
            this.hide();
            PromptControl.getInstance().autoDestroyText("技能不存在");
         }
      }
   }
}

