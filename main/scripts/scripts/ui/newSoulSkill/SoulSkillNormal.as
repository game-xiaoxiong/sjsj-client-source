package ui.newSoulSkill
{
   import cfg.staticCFG;
   import control.data.DataBackpackControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.beast.BeastXmlData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.newOrbment.NewOrbmentControl;
   import func.superEvolution.SuperEvolutionModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class SoulSkillNormal
   {
      
      private var m_content:MovieClip;
      
      private var m_mcEquipSkill:MovieClip;
      
      private var m_mcCombo:MovieClip;
      
      private var m_btnActiveCombo:F_button;
      
      private var m_btnLevelCombo:F_button;
      
      private var m_mcSkillBg:MovieClip;
      
      private var m_mcSkillCombo:ComboSkillGrid;
      
      private var m_mcSkillBeast:BeastSkillGrid;
      
      private var m_soulXmlData:SoulSlotXmlData;
      
      private var m_btnChange1:F_button;
      
      private var m_btnChange2:F_button;
      
      private var m_btnCancel1:F_button;
      
      private var m_btnCancel2:F_button;
      
      private var m_mcSoulHead:MovieClip;
      
      private var m_mcSoulHeadHolder:MovieClip;
      
      private var m_soulHead:ResetBitmap;
      
      private var m_skillVec:Vector.<OneSoulSkill>;
      
      private var m_mcChangeSkillDescribe:MovieClip;
      
      private var m_mcSkillOrbment:OneOrbmentSkillGrid;
      
      private var m_btnChangeOrbment:F_button;
      
      private var m_mcUseEnabled:F_itemTip;
      
      private var m_equipedSkillVec:Vector.<OneEquipedSkill>;
      
      private var m_btnEvolution:F_button;
      
      private var m_txtPassiveSkillTips:F_label;
      
      private var m_soulSlotData:SoulSlotData;
      
      private var m_recommend:F_button;
      
      private var m_mcSkillRecommendPanel:SkillRecommendView;
      
      private var m_costItem:PropBaseData;
      
      private var m_needItem:int;
      
      public function SoulSkillNormal(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcEquipSkill = m_content["fla_mcEquipSkill"]["fla_mcSkillInfo"];
         m_btnEvolution = new F_button(m_content["fla_btnEvolution"] as SimpleButton);
         m_txtPassiveSkillTips = new F_label(m_content["fla_txtPassiveSkillTips"]);
         m_txtPassiveSkillTips.visible = false;
         m_btnChange1 = new F_button(m_mcEquipSkill["fla_btnChange1"] as SimpleButton);
         m_btnChange2 = new F_button(m_mcEquipSkill["fla_btnChange2"] as SimpleButton);
         m_btnCancel1 = new F_button(m_mcEquipSkill["fla_btnCancel1"] as SimpleButton);
         m_btnCancel2 = new F_button(m_mcEquipSkill["fla_btnCancel2"] as SimpleButton);
         m_btnChangeOrbment = new F_button(m_mcEquipSkill["fla_btnChangeOrbment"] as SimpleButton);
         m_mcUseEnabled = new F_itemTip(m_content["fla_mcUseEnabled"] as MovieClip);
         m_mcUseEnabled.tipContent = "该武魂没有镶嵌星魂石，无法获得星魂技能";
         m_mcSoulHead = m_mcEquipSkill["fla_mcSoulHead"] as MovieClip;
         m_mcSoulHeadHolder = m_mcEquipSkill["fla_mcSoulHead"]["fla_mcSoulHeadHolder"] as MovieClip;
         m_soulHead = new ResetBitmap();
         m_mcSoulHeadHolder.addChild(m_soulHead);
         this.m_equipedSkillVec = new Vector.<OneEquipedSkill>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_equipedSkillVec.push(new OneEquipedSkill(m_mcEquipSkill["fla_mcSkillEquiped" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_mcSkillOrbment = new OneOrbmentSkillGrid(m_mcEquipSkill["fla_mcSkillOrbment"] as MovieClip);
         this.m_skillVec = new Vector.<OneSoulSkill>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            this.m_skillVec.push(new OneSoulSkill(m_content["fla_mcActiveSkill" + (_loc1_ + 1)] as MovieClip,_loc1_ + 3));
            _loc1_++;
         }
         m_mcChangeSkillDescribe = m_content["fla_mcChangeSkillDescribe"] as MovieClip;
         m_mcCombo = m_content["fla_mcEquipSkill"]["fla_mcCombo"];
         m_mcCombo.visible = false;
         m_mcSkillCombo = new ComboSkillGrid(m_mcCombo["fla_mcSkillCombo"] as MovieClip);
         m_btnActiveCombo = new F_button(m_mcCombo["fla_btnActiveCombo"] as SimpleButton);
         m_btnLevelCombo = new F_button(m_mcCombo["fla_btnLevelCombo"] as SimpleButton);
         m_btnLevelCombo.visible = false;
         m_mcSkillBg = m_content["fla_mcEquipSkill"]["fla_mcSkillBg"];
         m_mcSkillBg.gotoAndStop(1);
         m_mcSkillBeast = new BeastSkillGrid(m_mcEquipSkill["fla_mcSkillBeast"] as MovieClip);
         m_recommend = new F_button(m_content["fla_btnSkillRecommend"]);
         m_mcSkillRecommendPanel = new SkillRecommendView(m_content["fla_mcSkillRecommend"]);
         m_mcSkillRecommendPanel.visible = false;
         initListener();
      }
      
      private function initListener() : void
      {
         m_btnChange1.addEventListener("click",onChange1);
         m_btnChange2.addEventListener("click",onChange2);
         m_btnCancel1.addEventListener("click",onCancel);
         m_btnCancel2.addEventListener("click",onCancel);
         m_btnChangeOrbment.addEventListener("click",onOrbmentSkill);
         m_btnEvolution.visible = false;
         m_btnEvolution.addEventListener("click",onEvolution);
         m_btnActiveCombo.addEventListener("click",onActiveCombo);
         m_btnLevelCombo.addEventListener("click",onLevelCombo);
         m_recommend.addEventListener("mouseOver",onRecommendRollOver);
         m_recommend.addEventListener("mouseOut",onRecommendRollOut);
      }
      
      private function onRecommendRollOver(param1:MouseEvent) : void
      {
         m_mcSkillRecommendPanel.setSoulSkillData(m_soulSlotData);
         m_mcSkillRecommendPanel.visible = true;
      }
      
      private function onRecommendRollOut(param1:MouseEvent) : void
      {
         m_mcSkillRecommendPanel.visible = false;
      }
      
      public function updateSkillRecommend(param1:Array, param2:Array) : void
      {
         m_mcSkillRecommendPanel.setRecommendData(param1,param2);
      }
      
      private function onChange1(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().startChangeSkill(1);
      }
      
      private function onChange2(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().startChangeSkill(2);
      }
      
      private function onActiveCombo(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().openActiveComboSkill();
      }
      
      private function onLevelCombo(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc3_:PropBaseData = SoulSkillControl.getInstance().getCurrentSoul().ball;
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(_loc3_.soulBallSkillArr[5] + 1);
         if(_loc2_)
         {
            m_needItem = _loc2_.learnItem.needExp[1];
            m_costItem = GameData.g_propList.getProp(_loc2_.learnItem.needExp[2]);
            _loc5_ = "是否消耗<font color=\'#ff0000\'>" + m_needItem + "个" + m_costItem.name + "</font>升级此技能？";
            _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4,doSkillLevelUp);
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
      }
      
      private function doSkillLevelUp() : void
      {
         var _loc1_:int = DataBackpackControl.getInstance().getCountBySubType(m_costItem.itemId);
         if(_loc1_ < m_needItem)
         {
            PromptControl.getInstance().autoDestroyText("升级材料道具不足");
            return;
         }
         SoulSkillControl.getInstance().sendSoulLevelUpSkill(SoulModel.getInstance().curShowSoul.slotId,0,1);
      }
      
      private function onCancel(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().cancelChangeSkill();
      }
      
      private function onOrbmentSkill(param1:MouseEvent) : void
      {
         if(staticCFG.GameArea != 1 && !staticCFG.isCommonArea())
         {
            PromptControl.getInstance().autoDestroyText("战斗中不能替换星魂技能");
            return;
         }
         NewOrbmentControl.getInstance().openOrbmentPanel();
         NewOrbmentControl.getInstance().setCurrentPanel(1);
         NewOrbmentControl.getInstance().changeSlot(SoulSkillControl.getInstance().panelData.slot);
      }
      
      private function onEvolution(param1:MouseEvent) : void
      {
         if(m_soulSlotData.ball.superEvolutionType == 0)
         {
            SuperEvolutionModule.getInstance().checkAndOpenPanel(SoulSkillControl.getInstance().panelData.slot);
         }
         else
         {
            SuperEvolutionModule.getInstance().openPassPanel(m_soulSlotData.ball.id);
         }
      }
      
      public function setComboSkill(param1:SoulSlotXmlData) : void
      {
         this.m_mcCombo.visible = SoulSkillControl.getInstance().checkShowHSkill(SoulSkillControl.getInstance().getCurrentSoul());
         this.m_mcSkillBg.gotoAndStop(param1.isGhost + 1);
      }
      
      public function updateComboSkillStatus() : void
      {
         var _loc1_:PropBaseData = null;
         if(this.m_soulXmlData)
         {
            _loc1_ = SoulSkillControl.getInstance().getCurrentSoul().ball;
            if(this.m_soulXmlData.soulType == 16)
            {
               m_btnActiveCombo.visible = !SoulSkillControl.getInstance().checkActivePeerlessSkill(_loc1_);
               this.m_btnLevelCombo.visible = false;
               m_mcSkillCombo.refresh(this.m_soulXmlData.hKeySkillId,false);
            }
            else if(this.m_soulXmlData.isGhost > 0 || this.m_soulXmlData.hKeySkillId > 0)
            {
               m_mcSkillCombo.refresh(this.m_soulXmlData.hKeySkillId,this.m_soulXmlData.isGhost > 0);
               m_btnActiveCombo.visible = !SoulSkillControl.getInstance().checkActiveHSkill(_loc1_);
            }
            else if(this.m_soulXmlData.spSkillId > 0)
            {
               m_btnActiveCombo.visible = false;
               this.m_btnLevelCombo.visible = SoulSkillControl.getInstance().checkLevelSpSkill(_loc1_);
               m_mcSkillCombo.refresh(this.m_soulXmlData.spSkillId,false);
            }
         }
      }
      
      public function resetData(param1:SkillPanelData) : void
      {
         var _loc8_:BeastXmlData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:Object = null;
         var _loc4_:int = 0;
         m_soulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!m_soulSlotData)
         {
            m_content.visible = false;
            return;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(m_soulSlotData.itemId);
         if(!_loc2_ || _loc2_.soulType == 1)
         {
            m_content.visible = false;
            return;
         }
         m_soulXmlData = _loc2_;
         setComboSkill(_loc2_);
         updateComboSkillStatus();
         var _loc5_:int = 0;
         if(m_soulSlotData.ball.beastId > 0)
         {
            _loc8_ = SoulModel.getInstance().getBeastBase().getValue(m_soulSlotData.ball.beastId);
            if(_loc8_)
            {
               _loc5_ = int(_loc8_.skillId);
            }
         }
         m_mcSkillBeast.refresh(_loc5_);
         if(SuperEvolutionModule.getInstance().checkIsEvolutionSoul(m_soulSlotData.itemId))
         {
            m_btnEvolution.visible = true;
         }
         else
         {
            m_btnEvolution.visible = false;
         }
         m_txtPassiveSkillTips.visible = m_soulSlotData.itemId == 10014 && m_soulSlotData.ball.awakeLevel > -1 && m_soulSlotData.ball.superEvolutionType == 0;
         m_content.visible = true;
         if(param1.hasMask)
         {
            m_mcChangeSkillDescribe.visible = true;
            this.m_btnChange1.visible = false;
            this.m_btnChange2.visible = false;
            this.m_btnCancel1.visible = false;
            this.m_btnCancel2.visible = false;
            switch(param1.changeId - 1)
            {
               case 0:
                  this.m_btnCancel1.visible = true;
                  break;
               case 1:
                  this.m_btnCancel2.visible = true;
            }
         }
         else
         {
            m_mcChangeSkillDescribe.visible = false;
            this.m_btnChange1.visible = true;
            this.m_btnChange2.visible = true;
            this.m_btnCancel1.visible = false;
            this.m_btnCancel2.visible = false;
         }
         m_mcSkillOrbment.refresh(param1.slot);
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            this.m_equipedSkillVec[_loc6_].refresh();
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < m_skillVec.length)
         {
            if(_loc2_.awakeType != 2 && _loc6_ < m_soulSlotData.ball.awakeLevel)
            {
               this.m_skillVec[_loc6_].refresh(m_soulSlotData.ball.itemId,6);
            }
            else
            {
               this.m_skillVec[_loc6_].refresh(m_soulSlotData.ball.itemId,5);
            }
            _loc6_++;
         }
         if(m_soulSlotData)
         {
            _loc7_ = int(m_soulSlotData.ball.avatarResId);
            m_soulHead.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getBattleAvatar(_loc7_));
            _loc3_ = m_soulSlotData.ball.orbmentSlotList;
            for each(_loc9_ in _loc3_)
            {
               if(_loc9_.item != 0)
               {
                  _loc4_++;
               }
            }
            if(_loc4_ > 0)
            {
               this.m_btnChangeOrbment.visible = true;
               m_mcUseEnabled.visible = false;
            }
            else
            {
               this.m_btnChangeOrbment.visible = false;
               m_mcUseEnabled.visible = true;
            }
         }
         else
         {
            this.m_btnChangeOrbment.visible = false;
            m_mcUseEnabled.visible = false;
         }
      }
   }
}

