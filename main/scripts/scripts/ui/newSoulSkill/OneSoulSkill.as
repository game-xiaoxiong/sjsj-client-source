package ui.newSoulSkill
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.horseactivity.HorseData;
   import func.orbment.OrbmentModule;
   import net.protocol.skilllock.SkillLockSend;
   import newFunc.deityWeapon.DeityWeaponControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newSoulSkill.forbidden.ForbiddenSkillControl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   
   public class OneSoulSkill
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var isSoulCastingSkill:Boolean = false;
      
      private var m_soulCastingSkillId:int;
      
      private var m_btnSkillChange:F_button;
      
      private var m_btnSkillLearn:F_button;
      
      private var m_btnSkillLevelUp:F_button;
      
      private var m_textSkillName:F_label;
      
      private var m_mcExpIcon:MovieClip;
      
      private var m_mcFragment:MovieClip;
      
      private var m_textEnergy:F_label;
      
      private var m_textSkillLevel:F_label;
      
      private var m_mcSkillIcon:F_absGrid;
      
      private var m_btnSuperEvolution:F_button;
      
      private var m_btnFoundSoul:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_btnForbiden:F_button;
      
      private var m_origionTextX:Number;
      
      private var m_needItem:int;
      
      private var m_needExp:int;
      
      private var m_costItem:PropBaseData;
      
      private var m_mcMask:MovieClip;
      
      private var m_txtLimit:F_label;
      
      private var m_kStarPro:OneSoulNeedProgress;
      
      private var m_awake:Boolean;
      
      private var m_awakeType:int;
      
      private var m_maxLevel:int;
      
      public function OneSoulSkill(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_id = param2;
         initName();
      }
      
      public function get slotId() : int
      {
         return m_id;
      }
      
      private function initName() : void
      {
         m_btnSkillChange = new F_button(m_content["fla_btnSkillChange"] as SimpleButton);
         m_btnSkillLearn = new F_button(m_content["fla_btnSkillLearn"] as SimpleButton);
         m_btnSkillLevelUp = new F_button(m_content["fla_btnSkillLevelUp"] as SimpleButton);
         m_btnSuperEvolution = new F_button(m_content["fla_btnSuperEvolution"] as SimpleButton);
         m_btnFoundSoul = new F_button(m_content["fla_btnFoundSoul"] as SimpleButton);
         m_textSkillName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_mcExpIcon = m_content["fla_mcExpIcon"] as MovieClip;
         m_mcFragment = m_content["fla_mcFragment"] as MovieClip;
         m_textEnergy = new F_label(m_content["fla_textEnergy"] as TextField);
         m_textSkillLevel = new F_label(m_content["fla_textSkillLevel"] as TextField);
         m_mcSkillIcon = new F_absGrid(this.m_id,m_content["fla_mcSkillIcon"] as MovieClip);
         m_btnCancel = new F_button(m_content["fla_btnCancel"] as SimpleButton);
         m_btnForbiden = new F_button(m_content["fla_btnForbiden"] as SimpleButton);
         m_mcMask = m_content["fla_mcMask"] as MovieClip;
         m_txtLimit = new F_label(m_mcMask["fla_txtLimit"] as TextField);
         m_kStarPro = new OneSoulNeedProgress(m_content["fla_mcStarPro"]);
         m_kStarPro.visible = false;
         m_mcExpIcon.stop();
         m_mcFragment.stop();
         m_origionTextX = m_textEnergy.x;
         this.initListener();
      }
      
      private function initListener() : void
      {
         this.m_btnSkillChange.addEventListener("click",onSkillChange);
         this.m_btnSkillLevelUp.addEventListener("click",onSkillLevelUp);
         this.m_btnSuperEvolution.addEventListener("click",onSuperEvolution);
         this.m_btnFoundSoul.addEventListener("click",onFoundSoul);
         this.m_btnCancel.addEventListener("click",onSkillCancel);
         this.m_btnForbiden.addEventListener("click",onSkillForbiden);
      }
      
      private function onFoundSoul(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().closePanel();
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         SoulModel.getInstance().curShowSoul = _loc2_;
         if(_loc2_ && _loc2_.ball && !_loc2_.ball.hasGetOrbmentInfo)
         {
            OrbmentModule.getInstance().requestOrbmentInfo(_loc2_.slotId);
         }
         SoulControl.getInstance().switchTab(7);
      }
      
      private function onSkillCancel(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc2_)
         {
            return;
         }
         ForbiddenSkillControl.getInstance().requestCancelSkill(_loc2_.ball.specId,21);
      }
      
      private function onSkillForbiden(param1:MouseEvent) : void
      {
         ForbiddenSkillControl.getInstance().openPanelList(SoulSkillControl.getInstance().getCurrentSoul().ball,21);
      }
      
      private function onSkillChange(param1:MouseEvent) : void
      {
         if(this.isSoulCastingSkill)
         {
            SoulSkillControl.getInstance().clickChange(100,this.m_soulCastingSkillId);
         }
         else
         {
            SoulSkillControl.getInstance().clickChange(this.m_id);
         }
      }
      
      private function onSkillLevelUp(param1:MouseEvent) : void
      {
         var _soulSlotData:SoulSlotData;
         var _skillData:SkillData;
         var _own:int;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var onCheckBoxCallBack:*;
         var evt:MouseEvent = param1;
         if(SoulSkillControl.getInstance().showDownBtn && this.m_id >= 1 && this.m_id <= 8)
         {
            SoulSkillControl.getInstance().skillLevelDown(this.m_id);
         }
         else
         {
            switch(m_needItem - 1)
            {
               case 0:
                  break;
               case 1:
                  if(GameData.me.soulID == 10083)
                  {
                     PromptControl.getInstance().autoDestroyText("请在陈宫变强活动中升至六级");
                     return;
                  }
                  if(HorseData.getInstance().iStarNum < m_needExp)
                  {
                     return;
                  }
                  break;
               case 3:
                  onCheckBoxCallBack = function(param1:Boolean):void
                  {
                     SoulSkillControl.getInstance().alert = !param1;
                  };
                  _soulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
                  _skillData = SoulSkillControl.getInstance().panelData.getSkillByIndex(this.m_id);
                  if(_soulSlotData.ball.quality < 4 && _skillData.level >= 2)
                  {
                     PromptControl.getInstance().autoDestroyText("该品质下技能等级最高为2级");
                     return;
                  }
                  _own = DataBackpackControl.getInstance().getCountBySubType(this.m_costItem.itemId);
                  if(_own < this.m_needExp)
                  {
                     PromptControl.getInstance().autoDestroyText(this.m_costItem.name + "道具不足");
                     return;
                  }
                  if(SoulSkillControl.getInstance().alert)
                  {
                     _msg = "是否消耗<font color=\'#ff0000\'>" + this.m_needExp + "个" + this.m_costItem.name + "</font>升级此技能？";
                     _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4,doSkillLevelUp);
                     _prompt.checkLabel = "本次登录不再提示";
                     _prompt.checkBoxCallBack = onCheckBoxCallBack;
                     PromptWindowControl.getInstance().prompt(_prompt);
                  }
                  else
                  {
                     doSkillLevelUp();
                  }
                  break;
               default:
                  doSkillLevelUp();
            }
         }
      }
      
      private function doSkillLevelUp() : void
      {
         if(!this.isSoulCastingSkill)
         {
            SoulSkillControl.getInstance().skillLevelUp(this.m_id,m_maxLevel);
         }
      }
      
      private function onSkillLock(param1:MouseEvent) : void
      {
         SkillLockSend.sendActivitySkillRequest(this.m_id);
      }
      
      private function onSuperEvolution(param1:MouseEvent) : void
      {
         switch(m_needItem - 1)
         {
            case 0:
               SoulSkillControl.getInstance().skillEvolution();
         }
      }
      
      private function updateLevelUpBtnBy_LevelLimit(param1:SoulSlotXmlData) : void
      {
         var _loc2_:SoulSlotData = null;
         if(SoulSkillControl.getInstance().checkSkillLevelLimit(m_id) || !m_awake)
         {
            m_btnSkillLevelUp.visible = false;
            m_textEnergy.visible = false;
            m_mcExpIcon.visible = false;
            this.m_mcFragment.visible = false;
            m_mcMask.visible = true;
            if(m_awake)
            {
               m_txtLimit.text = (m_id - 3) * 10 + "级开放";
            }
            else
            {
               if(param1.awakeType == 2)
               {
                  m_txtLimit.text = "未激活";
               }
               else
               {
                  m_txtLimit.text = "5星解锁";
               }
               m_mcSkillIcon.enabled = false;
            }
            if(m_id == 16)
            {
               _loc2_ = SoulSkillControl.getInstance().getCurrentSoul();
               if(_loc2_.ball.deityWeaponPassiveSkillId > 0)
               {
                  m_mcMask.visible = false;
                  m_mcSkillIcon.enabled = true;
               }
            }
         }
         else
         {
            m_btnSkillLevelUp.visible = true;
            m_textEnergy.visible = true;
            m_mcExpIcon.visible = true;
            m_mcMask.visible = false;
         }
      }
      
      private function checkSoulSeal(param1:SoulSlotData) : Boolean
      {
         var _loc2_:Array = param1.ball.soulSealList;
         if(_loc2_ && _loc2_.length > 0)
         {
            if(this.m_id > 7)
            {
               return _loc2_[6] > 0;
            }
            return _loc2_[this.m_id - 1] > 0;
         }
         return false;
      }
      
      public function checkShowForbidenPassiveSkill() : Boolean
      {
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(SoulSkillControl.getInstance().getCurrentSoul().itemId);
         if(_loc1_ && _loc1_.soulType == 1 && SoulSkillControl.getInstance().getCurrentSoul().ball.quality == 4 && this.m_id == 16)
         {
            if(_loc1_.awakeType == 5)
            {
               return SoulSkillControl.getInstance().getCurrentSoul().ball.awakeLevel >= 5;
            }
            return true;
         }
         return false;
      }
      
      public function refresh(param1:int, param2:int = 5) : void
      {
         var _loc8_:SkillData = null;
         var _loc7_:int = 0;
         var _loc4_:SoulSlotXmlData = null;
         _loc4_ = null;
         var _loc9_:SoulSlotData = null;
         m_maxLevel = param2;
         m_kStarPro.visible = false;
         m_costItem = null;
         isSoulCastingSkill = false;
         var _loc5_:SkillData = SoulSkillControl.getInstance().panelData.getSkillByIndex(this.m_id);
         var _loc3_:int = int(GameData.me.nowExp);
         _loc9_ = SoulSkillControl.getInstance().getCurrentSoul();
         var _loc6_:int = int(_loc9_.ball.soulCastingSkill);
         if(_loc5_ == null && this.m_id == 8 && _loc6_ > 0)
         {
            _loc5_ = GameData.g_skillAll.getSkill(_loc6_);
            if(_loc5_)
            {
               this.m_soulCastingSkillId = _loc6_;
               this.isSoulCastingSkill = true;
            }
         }
         if(_loc5_)
         {
            m_awake = true;
            if(m_id == 16)
            {
               _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(param1);
               if(_loc4_)
               {
                  if(_loc4_.awakeType == 2)
                  {
                     m_awake = _loc9_.ball.awakeLevel > 0 || _loc9_.ball.itemId == 10028;
                     m_awakeType = 2;
                  }
                  else if(_loc4_.awakeType == 3)
                  {
                     m_awake = _loc9_.ball.quality >= 4;
                  }
                  else if(_loc4_.awakeSkill == _loc5_.id)
                  {
                     m_awake = _loc9_.ball.awakeLevel >= 5;
                  }
               }
            }
            this.m_btnCancel.visible = false;
            this.m_btnForbiden.visible = false;
            this.m_content.visible = true;
            if(this.m_id >= 3 && this.m_id <= 8)
            {
               if(_loc5_.level == 0)
               {
                  _loc5_.father = 1;
                  _loc5_.move = false;
               }
               else
               {
                  _loc5_.father = 1;
                  _loc5_.move = true;
               }
            }
            else if(_loc5_.level == 0)
            {
               _loc5_.father = 1;
               _loc5_.move = false;
            }
            else
            {
               _loc5_.father = 0;
            }
            m_mcSkillIcon.enabled = true;
            m_mcSkillIcon.addOrUpdateIcon(_loc5_,6,true);
            this.m_textSkillName.text = _loc5_.name;
            m_textSkillName.text = _loc5_.name;
            this.m_textSkillName.visible = true;
            this.m_textSkillLevel.visible = true;
            m_textSkillLevel.text = "Lv." + _loc5_.level;
            if(this.checkShowForbidenPassiveSkill())
            {
               this.m_btnCancel.visible = true;
               this.m_btnForbiden.visible = true;
               this.m_btnSkillLevelUp.visible = false;
               this.m_mcExpIcon.visible = false;
               this.m_btnForbiden.label = "替 换";
            }
            if(param1 != 10070 && _loc5_.maxLevel > 0)
            {
               param2 = int(_loc5_.maxLevel);
               m_maxLevel = param2;
            }
            if(_loc9_.ball.soulRebirth > 0)
            {
               if(this.m_id == 1)
               {
                  param2 += 1;
                  m_maxLevel = param2 + 1;
               }
               else if(this.m_id >= 2 && this.m_id <= 8)
               {
                  if(checkSoulSeal(_loc9_))
                  {
                     param2 += 1;
                     m_maxLevel = param2 + 1;
                  }
               }
            }
            if(this.isSoulCastingSkill)
            {
               param2 = 3;
               m_maxLevel = 3;
            }
            _loc8_ = GameData.g_skillAll.getSkill(_loc5_.id + 1);
            if(_loc8_ && _loc8_.level > param2)
            {
               _loc8_ = null;
            }
            if(_loc8_ && !_loc8_.learnItem)
            {
               _loc8_ = null;
            }
            if(_loc5_.id == 30115201)
            {
               _loc8_ = null;
            }
            if(m_id == 16)
            {
               if(_loc9_.ball.deityWeaponId != "" && _loc9_.ball.deityWeaponQuality == 1)
               {
                  _loc8_ = null;
               }
            }
            this.m_btnSkillChange.visible = false;
            this.m_btnSkillLearn.visible = false;
            this.m_btnSkillLevelUp.visible = false;
            this.m_btnSuperEvolution.visible = false;
            this.m_btnFoundSoul.visible = false;
            this.m_mcFragment.visible = false;
            this.m_mcFragment.stop();
            this.m_mcExpIcon.visible = true;
            m_mcExpIcon.play();
            if(m_awake && SoulSkillControl.getInstance().panelData.hasMask)
            {
               if(this.m_id >= 3 && this.m_id <= 8)
               {
                  if(_loc5_.level > 0)
                  {
                     this.m_btnSkillChange.visible = true;
                     this.m_mcExpIcon.visible = false;
                     m_mcExpIcon.stop();
                     this.m_textEnergy.visible = false;
                  }
                  else if(_loc8_)
                  {
                     if(_loc8_.learnItem.needExp[0] == 0)
                     {
                        this.m_btnSkillLevelUp.visible = true;
                        m_btnSuperEvolution.visible = false;
                        this.m_textEnergy.visible = true;
                     }
                     else
                     {
                        m_btnSuperEvolution.visible = true;
                        this.m_btnSkillLevelUp.visible = false;
                        this.m_textEnergy.visible = false;
                        this.m_mcExpIcon.visible = false;
                        m_mcExpIcon.gotoAndStop(1);
                     }
                  }
               }
               else
               {
                  this.m_btnSkillLevelUp.visible = true;
                  m_mcExpIcon.stop();
                  this.m_textEnergy.visible = true;
               }
            }
            else if(this.isSoulCastingSkill == false)
            {
               _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(param1);
               updateLevelUpBtnBy_LevelLimit(_loc4_);
            }
            if(_loc8_ && _loc5_.learnItem.canLevelUp && this.isSoulCastingSkill == false)
            {
               _loc7_ = int(_loc8_.learnItem.needExp[1]);
               m_needItem = _loc8_.learnItem.needExp[0];
               m_needExp = _loc7_;
               if(m_needItem == 0 && _loc7_ <= GameData.me.nowExp)
               {
                  m_textEnergy.htmlText = _loc7_.toString();
                  m_mcExpIcon.filters = [];
                  this.m_btnSkillLevelUp.enabled = true;
               }
               else if(m_needItem == 0)
               {
                  m_textEnergy.htmlText = TextFieldUtil.getHtmlFont(_loc7_.toString(),"FF0000",0);
                  m_mcExpIcon.filters = ColorTool.FILTER_GREY_COLOR;
                  m_mcExpIcon.gotoAndStop(1);
                  this.m_btnSkillLevelUp.enabled = true;
               }
               else if(m_needItem == 1 || m_needItem == 2)
               {
                  if(m_needItem == 2)
                  {
                     _loc9_ = SoulSkillControl.getInstance().getCurrentSoul();
                     if(_loc9_.ball.itemId != 10096)
                     {
                        this.m_btnSkillLevelUp.visible = true;
                        this.m_btnSkillLevelUp.enabled = true;
                     }
                     else if(HorseData.getInstance().iStarNum >= _loc7_)
                     {
                        this.m_btnSkillLevelUp.visible = true;
                     }
                     else
                     {
                        this.m_btnSkillLevelUp.visible = false;
                        m_kStarPro.visible = true;
                        m_kStarPro.percent = HorseData.getInstance().iStarNum * 100 / _loc7_;
                     }
                     m_btnSuperEvolution.visible = false;
                  }
                  else
                  {
                     m_btnSuperEvolution.visible = true;
                     this.m_btnSkillLevelUp.visible = false;
                  }
                  this.m_textEnergy.visible = false;
                  this.m_mcExpIcon.visible = false;
                  m_mcExpIcon.stop();
               }
               else if(m_needItem == 4)
               {
                  this.m_mcFragment.visible = true;
                  this.m_mcFragment.play();
                  this.m_mcExpIcon.visible = false;
                  this.m_btnSkillLevelUp.enabled = true;
                  m_mcExpIcon.stop();
                  m_costItem = GameData.g_propList.getProp(_loc8_.learnItem.needExp[2]);
                  m_textEnergy.htmlText = _loc7_.toString();
               }
               m_textEnergy.x = m_origionTextX;
            }
            else
            {
               m_textEnergy.htmlText = "满级";
               m_textEnergy.x = m_origionTextX - 10;
               this.m_btnSkillLevelUp.enabled = false;
               this.m_mcExpIcon.visible = false;
               m_mcExpIcon.gotoAndStop(1);
               if(m_mcMask && m_awake)
               {
                  m_mcMask.visible = false;
               }
               if(m_id == 16)
               {
                  if(DeityWeaponControl.getInstance().checkDeityWeaponExitPassiveSkill(_loc9_))
                  {
                     this.m_btnSkillChange.visible = true;
                     this.m_btnSkillLevelUp.visible = false;
                  }
               }
               if(this.isSoulCastingSkill && _loc5_.maxLevel < 3)
               {
                  m_textEnergy.htmlText = "";
                  m_btnFoundSoul.visible = true;
                  m_btnFoundSoul.enabled = true;
               }
            }
            if(this.m_id == 16 && m_awakeType == 2)
            {
               this.m_btnSkillLevelUp.enabled = false;
            }
         }
         else
         {
            if(checkShowForbidenPassiveSkill())
            {
               this.m_content.visible = true;
               this.m_btnForbiden.visible = true;
               this.m_btnForbiden.label = "学 习";
               m_mcExpIcon.visible = false;
               this.m_btnSkillLevelUp.visible = false;
               m_textEnergy.visible = false;
               m_textSkillName.visible = false;
               m_textSkillLevel.visible = false;
               this.m_btnCancel.visible = false;
               m_mcMask.visible = false;
               m_btnSkillChange.visible = false;
               m_btnSuperEvolution.visible = false;
               m_mcSkillIcon.addOrUpdateIcon(null);
            }
            else
            {
               this.m_content.visible = false;
               m_mcExpIcon.gotoAndStop(1);
            }
            this.m_btnFoundSoul.visible = false;
            this.m_mcFragment.visible = false;
            this.m_mcFragment.stop();
         }
         m_btnSkillLevelUp.label = "升 级";
         if(SoulSkillControl.getInstance().showDownBtn)
         {
            if(this.m_id >= 1 && this.m_id <= 8 && this.isSoulCastingSkill == false)
            {
               m_btnSkillLevelUp.label = "降 级";
               m_btnSkillLevelUp.enabled = true;
            }
         }
         if(!SoulSkillControl.getInstance().panelData.isOpen)
         {
            m_mcExpIcon.gotoAndStop(1);
         }
      }
   }
}

