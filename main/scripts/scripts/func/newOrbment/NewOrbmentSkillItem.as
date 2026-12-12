package func.newOrbment
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import func.orbment.skill.OneOrbmentSkill;
   import func.orbment.skill.OrbmentSkillConfig;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class NewOrbmentSkillItem
   {
      
      private static const SKILL_NONE:int = 0;
      
      private static const SKILL_LEARN:int = 1;
      
      private static const SKILL_UPGRADE:int = 2;
      
      private static const SKILL_FULL:int = 3;
      
      private var m_content:MovieClip;
      
      private var m_skillId:int;
      
      private var m_status:int;
      
      private var m_equiped:Boolean;
      
      private var m_txtName:F_label;
      
      private var m_icon:F_absGrid;
      
      private var m_mcPointItems:Vector.<NewOrbmentPointItem>;
      
      private var m_mcPointTips:Vector.<F_itemTip>;
      
      private var m_mcUsing:MovieClip;
      
      private var m_mcMask:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_btnLearn:SimpleButton;
      
      private var m_btnUpgrade:SimpleButton;
      
      private var m_btnReplace:SimpleButton;
      
      private var m_btnWakeUp:SimpleButton;
      
      private var m_mcWakeUp:MovieClip;
      
      private var m_btnImprint:SimpleButton;
      
      private var m_btnBack:SimpleButton;
      
      private var costImprintStone:int;
      
      public function NewOrbmentSkillItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         m_txtName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_mcPointItems = new Vector.<NewOrbmentPointItem>();
         m_mcPointTips = new Vector.<F_itemTip>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = m_content["fla_mcPointItem" + _loc2_] as MovieClip;
            m_mcPointItems.push(new NewOrbmentPointItem(_loc1_));
            m_mcPointTips.push(new F_itemTip(_loc1_));
            _loc2_++;
         }
         m_icon = new F_absGrid(1,m_content["fla_mcOrbmentSkill"] as MovieClip);
         m_mcUsing = m_content["fla_mcUsing"] as MovieClip;
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_btnLearn = m_content["fla_btnLearn"] as SimpleButton;
         m_btnUpgrade = m_content["fla_btnUpgrade"] as SimpleButton;
         m_btnReplace = m_content["fla_btnReplace"] as SimpleButton;
         m_btnWakeUp = m_content["fla_btnStoneWakeUp"] as SimpleButton;
         m_mcWakeUp = m_content["fla_mcStoneWakeUp"];
         m_mcWakeUp.mouseEnabled = false;
         m_btnImprint = m_content["fla_btnStoneImprint"] as SimpleButton;
         m_btnBack = m_content["fla_btnStoneBack"] as SimpleButton;
      }
      
      public function resetData(param1:OneOrbmentSkill = null) : void
      {
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc12_:Boolean = false;
         var _loc2_:Array = null;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:* = 0;
         if(!param1)
         {
            resetView();
            return;
         }
         this.m_content.visible = true;
         var _loc7_:OneOrbmentSkill = OrbmentSkillConfig.getInstance().getOneOrbmentSkillById(param1.id + 1);
         var _loc5_:SkillData = GameData.g_skillAll.getSkill(param1.id);
         var _loc11_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         if(_loc5_ && _loc11_)
         {
            m_skillId = _loc5_.id;
            m_icon.addOrUpdateIcon(_loc5_);
            m_txtName.text = _loc5_.name;
            m_mcWakeUp.visible = false;
            m_btnBack.visible = false;
            _loc6_ = _loc11_.ball.awakeSkillIdList;
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               if(param1.awakeSkillId == _loc6_[_loc8_])
               {
                  m_mcWakeUp.visible = true;
                  m_btnBack.visible = NewOrbmentControl.getInstance().getIfImprintSkillById(param1.awakeSkillId) && !NewOrbmentControl.getInstance().isHiddenIBButton(_loc5_.id);
               }
               _loc8_++;
            }
            costImprintStone = 0;
            m_btnWakeUp.visible = NewOrbmentControl.getInstance().getCanAwakeSkillIdById(_loc5_.id);
            if(NewOrbmentControl.getInstance().getIfImprintSkill(_loc5_.id))
            {
               _loc3_ = NewOrbmentControl.getInstance().skillIndexOfImprint(_loc11_,_loc5_.id);
               if(_loc3_)
               {
                  costImprintStone = _loc11_.ball.backStoneIdList[_loc3_];
               }
               _loc12_ = true;
               if(_loc5_.id == 25300204 || _loc5_.id == 25600203)
               {
                  _loc12_ = !NewOrbmentControl.getInstance().isHiddenIBButton(_loc5_.id + 2);
               }
               else
               {
                  _loc12_ = !NewOrbmentControl.getInstance().isHiddenIBButton(_loc5_.id + 1);
               }
               m_btnImprint.visible = costImprintStone <= 0 && NewOrbmentControl.getInstance().notNeedShowImprintBtn(_loc11_,_loc5_.id) && _loc12_;
               m_btnBack.visible = costImprintStone > 0 && !NewOrbmentControl.getInstance().isHiddenIBButton(_loc5_.id);
               m_btnWakeUp.visible = false;
            }
            else
            {
               if(NewOrbmentControl.getInstance().getIfAwakeSkillById(_loc5_.id))
               {
                  m_btnBack.visible == NewOrbmentControl.getInstance().getIfImprintSkillById(_loc5_.id);
               }
               else
               {
                  m_btnBack.visible = false;
               }
               m_btnImprint.visible = false;
            }
            if(!param1.checkCanLearn(_loc11_.ball.lineCountArr))
            {
               m_content.buttonMode = false;
               m_status = 1;
               m_btnLearn.visible = true;
               m_mcMask.visible = true;
               m_btnReplace.visible = false;
               m_mcUsing.visible = false;
               m_mcSelect.visible = false;
               m_btnUpgrade.visible = false;
            }
            else
            {
               m_btnLearn.visible = false;
               m_mcMask.visible = false;
               if(_loc7_)
               {
                  m_status = 2;
                  if(NewOrbmentControl.getInstance().getCanAwakeSkillIdById(_loc5_.id))
                  {
                     m_btnUpgrade.visible = false;
                  }
                  else
                  {
                     m_btnUpgrade.visible = true;
                  }
               }
               else
               {
                  m_status = 3;
                  m_btnUpgrade.visible = false;
               }
               if(param1.id == OrbmentModule.getInstance().currentEquipSkill)
               {
                  m_mcUsing.visible = true;
                  m_mcSelect.visible = true;
                  m_btnReplace.visible = false;
                  m_equiped = true;
               }
               else
               {
                  m_mcUsing.visible = false;
                  m_mcSelect.visible = false;
                  m_btnReplace.visible = true;
                  m_equiped = false;
               }
            }
            _loc2_ = param1.attrList;
            _loc10_ = int(_loc2_.length);
            _loc4_ = 0;
            _loc9_ = 0;
            while(_loc9_ < _loc10_)
            {
               if(_loc2_[_loc9_] && _loc2_[_loc9_] > 0)
               {
                  if(param1.bestLine)
                  {
                     m_mcPointTips[_loc4_].tipContent = "星魂技能所需星点：\n" + OrbmentModule.STONE_LIMIT_NAME[_loc9_] + "x" + _loc2_[_loc9_];
                     m_mcPointItems[_loc4_++].setTypeAndCountAndOwn(_loc9_,_loc2_[_loc9_],param1.bestLine[_loc9_]);
                  }
                  else
                  {
                     m_mcPointItems[_loc4_++].setTypeAndCountAndOwn(_loc9_,_loc2_[_loc9_],0);
                  }
               }
               _loc9_++;
            }
            _loc9_ = 0;
            while(_loc9_ < _loc4_)
            {
               m_mcPointItems[_loc9_].x = 226 + ((_loc9_ << 1) - _loc4_) * 22;
               _loc9_++;
            }
            _loc9_ = _loc4_;
            while(_loc9_ < 3)
            {
               m_mcPointItems[_loc9_].setTypeAndCountAndOwn(1,0,0);
               _loc9_++;
            }
         }
         else
         {
            resetView();
         }
         if(NewOrbmentControl.getInstance().panelData.skillSelected == m_skillId || m_equiped)
         {
            this.select = true;
         }
         else
         {
            this.select = false;
         }
      }
      
      private function resetView() : void
      {
         var _loc1_:int = 0;
         m_content.buttonMode = false;
         this.m_content.visible = false;
         m_icon.addOrUpdateIcon(null);
         m_txtName.text = "没技能啦~";
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_mcPointItems[_loc1_].setTypeAndCountAndOwn(1,0,0);
            _loc1_++;
         }
         m_mcUsing.visible = false;
         m_mcSelect.visible = false;
         m_mcMask.visible = false;
         m_btnLearn.visible = false;
         m_btnUpgrade.visible = false;
         m_btnReplace.visible = false;
         m_skillId = 0;
         m_equiped = false;
      }
      
      public function set select(param1:Boolean) : void
      {
      }
      
      public function addAllListener() : void
      {
         m_btnLearn.addEventListener("click",onLearnSkill);
         m_btnUpgrade.addEventListener("click",onUpgradeSkill);
         m_btnReplace.addEventListener("click",onReplaceSkill);
         m_content.addEventListener("mouseOver",onSelectItem);
         m_btnWakeUp.addEventListener("click",onWakeUpStone);
         m_btnImprint.addEventListener("click",onImprintStone);
         m_btnBack.addEventListener("click",onBackWakeUpStone);
      }
      
      public function removeAllListener() : void
      {
         m_btnLearn.removeEventListener("click",onLearnSkill);
         m_btnUpgrade.removeEventListener("click",onUpgradeSkill);
         m_btnReplace.removeEventListener("click",onReplaceSkill);
         m_content.removeEventListener("mouseOver",onSelectItem);
         m_btnWakeUp.removeEventListener("click",onWakeUpStone);
         m_btnImprint.removeEventListener("click",onImprintStone);
         m_btnBack.removeEventListener("click",onBackWakeUpStone);
      }
      
      private function onBackWakeUpStone(param1:MouseEvent) : void
      {
         var _loc8_:String = null;
         NewOrbmentControl.getInstance().updateBackData(m_skillId);
         var _loc6_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         var _loc2_:int = NewOrbmentControl.getInstance().skillIndexOfImprint(_loc6_,m_skillId);
         costImprintStone = _loc6_.ball.backStoneIdList[_loc2_];
         var _loc7_:PropBaseData = GameData.g_propList.getProp(costImprintStone);
         var _loc5_:String = _loc7_.name;
         var _loc3_:String = NewOrbmentControl.getInstance().imprintSkillName;
         _loc8_ = "确认消耗<font color=\'#FF0000\'>星魂溯原符*1</font>进行星魂觉醒刻印溯原，溯原后返回<font color=\'#FF0000\'>" + _loc5_ + "*1</font>,星魂技能【<font color=\'#FF0000\'>" + _loc3_ + "</font>】将失去觉醒状态，确认溯原？";
         var _loc4_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc8_,"提示",2,confirmClickCancel);
         _loc4_.yesLabel = "确定";
         _loc4_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc4_);
      }
      
      private function confirmClickCancel() : void
      {
         NewOrbmentControl.getInstance().requestBack(m_skillId);
      }
      
      private function onImprintStone(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openImprintHint(m_skillId + 1);
      }
      
      private function onWakeUpStone(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openWakeUpHint(m_skillId + 1);
      }
      
      private function onSelectItem(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().chooseItem(11,m_skillId);
      }
      
      private function onLearnSkill(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openSkillHint(m_skillId);
      }
      
      private function onUpgradeSkill(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openSkillHint(m_skillId + 1);
      }
      
      private function onReplaceSkill(param1:MouseEvent) : void
      {
         if(m_skillId != 0)
         {
            NewOrbmentControl.getInstance().requestEquipSkill(m_skillId);
         }
      }
   }
}

