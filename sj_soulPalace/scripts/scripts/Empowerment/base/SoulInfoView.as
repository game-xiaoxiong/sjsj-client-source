package Empowerment.base
{
   import Empowerment.EmpowermentControl;
   import Empowerment.EmpowermentSend;
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import cfg.constEffectByHandCFG;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.data.DataSoulAvatarControl;
   import control.events.DataRoleEvent;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.SoulAvatarData;
   import data.equip.SuitDataControl;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import net.LearnSkillSend;
   import render.cell.CellGraphicsWrapper;
   import soulSkill.base.SoulSlotView;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.tip.F_itemTip;
   import utils.DataUtils;
   
   public class SoulInfoView extends F_displayPlugin implements ITween
   {
      
      private var m_view:MovieClip;
      
      private var m_levelUpBtn:F_button;
      
      private var m_btnTip:F_itemTip;
      
      private var m_fastBtn:F_button;
      
      private var m_fastBtnTip:F_itemTip;
      
      private var m_elementIcon:ElementIcon;
      
      private var m_data:SoulSlotData;
      
      private var m_attrPanel:SoulAttrPanel;
      
      private var m_soulBackGround:ResetBitmap;
      
      private var m_avatar:ResetBitmap;
      
      private var m_holder:MovieClip;
      
      private var m_mcCantLevel:MovieClip;
      
      private var m_curFrame:int;
      
      private var m_toFrame:int;
      
      private var m_mcCantFast:MovieClip;
      
      private var m_shape:Shape;
      
      private var m_isEffCompleted:Boolean;
      
      private var m_levelUpEff:CellGraphicsWrapper;
      
      private var m_effId:int = 7;
      
      private var m_currentLvl:int = 0;
      
      private var m_state:Boolean;
      
      private var m_checkBox:CheckBoxProxy;
      
      public function SoulInfoView(param1:MovieClip)
      {
         super(param1);
         this.m_view = param1;
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.m_levelUpBtn = new F_button(this.m_view["fla_btnLevelUp"] as SimpleButton);
         this.m_mcCantLevel = this.m_view["fla_mcCantLevelUp"];
         this.m_mcCantLevel.mouseChildren = false;
         this.m_mcCantLevel.mouseEnabled = false;
         this.m_fastBtn = new F_button(this.m_view["fla_btnFast"] as SimpleButton);
         this.m_mcCantFast = this.m_view["fla_mcCantFast"];
         this.m_mcCantFast.mouseChildren = false;
         this.m_mcCantFast.mouseEnabled = false;
         this.m_btnTip = new F_itemTip(this.m_view["fla_btnLevelUp"]);
         this.m_fastBtnTip = new F_itemTip(this.m_view["fla_btnFast"]);
         this.m_avatar = new ResetBitmap();
         this.m_soulBackGround = new ResetBitmap();
         this.m_holder = this.m_view["fla_mcAvatarHolder"];
         this.m_holder.addChild(this.m_soulBackGround);
         this.m_holder.addChild(this.m_avatar);
         this.m_shape = new Shape();
         this.m_shape.x = 105;
         this.m_shape.y = 270;
         this.m_elementIcon = new ElementIcon();
         this.m_elementIcon.x = 160;
         this.m_elementIcon.y = 10;
         this.m_holder.addChild(this.m_elementIcon);
         this.m_levelUpEff = new CellGraphicsWrapper(Global.g_ResourcesManager,this.m_shape.graphics,constCFG.PROXY_RESOURCE_MAP_EFFECT);
         this.m_levelUpEff.id = constEffectByHandCFG.PLAYER_LEVUP;
         this.m_levelUpEff.addEventListener("ActionChange",this.onEffectCompleted);
         this.m_holder.addChild(this.m_shape);
         this.m_attrPanel = new SoulAttrPanel(this.m_view);
         this.m_isEffCompleted = true;
         this.m_checkBox = new CheckBoxProxy(this.m_view["fla_checkBox"]);
         this.m_checkBox.addEventListener(MouseEvent.CLICK,this.onlockLevelClick);
      }
      
      public function openInit() : void
      {
         this.m_attrPanel.update();
         this.updateBtnState();
         this.updateAvatar();
         GameData.me.addEventListener(DataRoleEvent.CHANGE_SUIT_SOULBACKGROUNG,this.updateSoulBackground);
         Global.g_LocalEvents.addEventListener(LocalEvent.SOUL_LEVEL_CHANGED,this.onSoulLevelUp);
      }
      
      public function updateSoulLockState() : void
      {
         this.updateBtnState();
      }
      
      private function onlockLevelClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SoulSlotData = SoulSlotView.slotData;
         if(_loc2_.ball.soulBallLv < 50)
         {
         }
         this.m_state = !this.m_checkBox.select;
         if(this.m_state)
         {
            _loc3_ = 0;
         }
         else
         {
            _loc3_ = 1;
         }
         EmpowermentSend.requestSoulSlotLockState(SoulSlotView.selectSlotId,_loc3_);
         this.updateBtnState();
      }
      
      private function updateSoulBackground(param1:Event = null) : void
      {
         this.m_soulBackGround.getBitmapDataByStr(SuitDataControl.getInstance().getResName(GameData.me.suiteSoulBackground));
      }
      
      private function updateBtnState() : void
      {
         var _loc1_:SoulSlotData = SoulSlotView.slotData;
         var _loc2_:int = EmpowermentControl.getInstance().curSoulSlot;
         this.m_checkBox.select = _loc1_.ball.soulLockState50;
         if(_loc2_ == SoulSlotView.selectSlotId)
         {
            this.m_checkBox.select = EmpowermentControl.getInstance().curSoulLockState;
         }
         if(_loc1_.ball.soulBallLv > 50)
         {
            this.m_checkBox.select = false;
         }
         this.m_state = !this.m_checkBox.select;
         if(GameData.me.canGPLevelUp)
         {
            if(Boolean(_loc1_) && _loc1_.ball.soulBallLv == 100)
            {
               this.m_btnTip.tipContent = "已满级！";
               this.m_fastBtnTip.tipContent = "已满级！";
               this.m_mcCantLevel.visible = false;
               this.m_mcCantFast.visible = false;
               this.m_levelUpBtn.enabled = true;
               this.m_fastBtn.enabled = true;
               return;
            }
            if(GameData.me.nowExp == 0)
            {
               this.m_btnTip.tipContent = "你的能量用光了，去卧龙塔赚能量吧！";
               this.m_fastBtnTip.tipContent = "你的能量用光了，去卧龙塔赚能量吧！";
            }
            else
            {
               this.m_btnTip.tipContent = "";
               this.m_fastBtnTip.tipContent = "";
            }
            if(_loc1_.ball.soulBallLv == 50 && this.m_state == 0)
            {
               this.m_mcCantLevel.visible = true;
               this.m_mcCantFast.visible = true;
               this.m_levelUpBtn.enabled = false;
               this.m_fastBtn.enabled = false;
            }
            else
            {
               this.m_mcCantLevel.visible = false;
               this.m_mcCantFast.visible = false;
               this.m_levelUpBtn.enabled = true;
               this.m_fastBtn.enabled = true;
            }
         }
         else
         {
            this.m_btnTip.tipContent = "武魂升级是GP功能赶紧成为GP吧！";
            this.m_fastBtnTip.tipContent = "武魂升级是GP功能赶紧成为GP吧！";
         }
         this.m_levelUpBtn.addEventListener(MouseEvent.CLICK,this.onLevelUpBtnClick);
         this.m_fastBtn.addEventListener(MouseEvent.CLICK,this.onFastBtnClick);
      }
      
      private function onSoulLevelUp(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == SoulSlotView.slotData.slotId)
         {
            this.startTween();
         }
      }
      
      private function startTween() : void
      {
         var _loc2_:SoulLevelXmlData = null;
         var _loc1_:SoulSlotData = SoulSlotView.slotData;
         if(_loc1_ == null || _loc1_.ball == null)
         {
            return;
         }
         var _loc3_:int = int(_loc1_.ball.soulBallLv);
         if(_loc3_ == 100)
         {
            _loc2_ = SoulModel.getInstance().getLevelKeyBox().getValue(100);
         }
         else
         {
            _loc2_ = SoulModel.getInstance().getLevelKeyBox().getValue(_loc1_.ball.soulBallLv + 1);
         }
         this.m_curFrame = this.m_attrPanel.expBar.currentFrame;
         var _loc4_:int = int(SoulModel.getInstance().travelerExp(_loc1_.ball,_loc2_.exp));
         if(_loc1_.ball.soulRebirth > 0)
         {
            _loc4_ = int(SoulModel.getInstance().travelerExp(_loc1_.ball,_loc2_.rebirthExp));
         }
         this.m_toFrame = _loc1_.ball.soulBallExp * 100 / _loc4_;
         if(_loc3_ > this.m_currentLvl)
         {
            this.m_toFrame = 0;
            this.m_isEffCompleted = false;
            this.m_levelUpEff.reset(DataActionControl.getInstance().getActionData(constCFG.ACT_MOVIE,-1,this.m_effId));
         }
         if(this.m_toFrame == 0)
         {
            this.m_toFrame = this.m_attrPanel.expBar.totalFrames;
         }
         TweenControl.getInstance().addTween(this);
      }
      
      private function updateAvatar() : void
      {
         var _loc4_:SoulAvatarData = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc1_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(SoulSlotView.slotData.ball.avatarResId);
         var _loc2_:String = _loc1_.bodyName;
         if(SoulSlotView.slotData.ball.soulSkinItem > 0)
         {
            _loc4_ = DataSoulAvatarControl.getInstance().getSoulAvata(SoulSlotView.slotData.ball.id);
            _loc2_ = _loc4_.bodyName + "_" + SoulSlotView.slotData.ball.soulSkinItem;
            if(_loc4_.skinPosition)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_.skinPosition.length)
               {
                  _loc6_ = _loc4_.skinPosition[_loc5_];
                  if(SoulSlotView.slotData.ball.soulSkinItem == _loc6_[0])
                  {
                     this.m_avatar.x = _loc6_[1];
                     this.m_avatar.y = _loc6_[2];
                     break;
                  }
                  _loc5_++;
               }
            }
         }
         else
         {
            this.m_avatar.x = _loc1_.bodyX;
            this.m_avatar.y = _loc1_.bodyY;
         }
         this.m_avatar.getBitmapDataByStr(_loc2_);
         this.updateSoulBackground();
         var _loc3_:int = int(DataUtils.getSoulElementType(SoulSlotView.slotData.ball));
         this.m_elementIcon.update(SoulSlotView.slotData.ball);
      }
      
      private function onFastBtnClick(param1:MouseEvent) : void
      {
         this.onLevelUp(2);
      }
      
      private function onLevelUpBtnClick(param1:MouseEvent) : void
      {
         this.onLevelUp(1);
      }
      
      private function onLevelUp(param1:int) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:SoulLevelXmlData = null;
         if(!GameData.me.canGPLevelUp)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent(VipEvent.TO_BECOME_GP_EVENT));
            LearnSkillSend.sendFeedSoulId(SoulSlotView.selectSlotId,_loc8_);
            return;
         }
         if(GameData.me.nowExp <= 0)
         {
            if(staticCFG.count_EnergyBuy <= 0)
            {
               _loc2_ = new PromptMsgCanCallBack("能量用尽，请到战魂殿或远航赚取能量。","提示信息");
               _loc2_.yesLabel = "我知道了";
               StaticModule.promptControl.namespace1::autoDestroyText("能量用尽，请到战魂殿或远航赚取能量。");
               return;
            }
            _loc2_ = new PromptMsgCanCallBack("您的能量不足，是否要购买能量晶？","提示信息",PromptWindowControl.PROMPT_TYPE_YES_NO,StaticModule.energyUseModule.openPanel);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         var _loc3_:SoulSlotData = SoulSlotView.slotData;
         var _loc4_:int = int(_loc3_.ball.soulBallExp);
         var _loc5_:int = 1;
         if(param1 == 2)
         {
            _loc5_ = 10;
            _loc9_ = 100 - _loc3_.ball.soulBallLv;
            if(_loc9_ < _loc5_)
            {
               _loc5_ = _loc9_;
            }
         }
         var _loc6_:int = 0;
         var _loc7_:int = 1;
         while(_loc7_ <= _loc5_)
         {
            _loc10_ = SoulModel.getInstance().getLevelKeyBox().getValue(_loc3_.ball.soulBallLv + _loc7_);
            if(!_loc10_)
            {
               _loc10_ = SoulModel.getInstance().getLevelKeyBox().getValue(_loc3_.ball.soulBallLv);
            }
            if(_loc3_.ball.soulRebirth > 0)
            {
               _loc6_ += SoulModel.getInstance().travelerExp(_loc3_.ball,_loc10_.rebirthExp);
            }
            else
            {
               _loc6_ += SoulModel.getInstance().travelerExp(_loc3_.ball,_loc10_.exp);
            }
            _loc7_++;
         }
         _loc8_ = _loc6_ - _loc4_;
         if(_loc8_ > GameData.me.nowExp)
         {
            _loc8_ = int(GameData.me.nowExp);
         }
         if(_loc3_.ball.soulBallLv == 100)
         {
            return;
         }
         if(GameData.me.nowExp == 0)
         {
            return;
         }
         this.m_levelUpBtn.enabled = false;
         this.m_mcCantLevel.visible = true;
         this.m_fastBtn.enabled = false;
         this.m_mcCantFast.visible = true;
         LearnSkillSend.sendFeedSoulId(SoulSlotView.selectSlotId,_loc8_);
         this.m_currentLvl = _loc3_.ball.soulBallLv;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         this.m_shape.graphics.clear();
         this.m_curFrame += 5;
         if(this.m_toFrame <= this.m_curFrame)
         {
            this.m_toFrame = this.m_curFrame;
            if(this.m_isEffCompleted)
            {
               this.onCompleted();
               return;
            }
         }
         this.m_levelUpEff.render(param1);
         this.m_attrPanel.expBar.gotoAndStop(this.m_curFrame);
      }
      
      private function onEffectCompleted(param1:Event) : void
      {
         this.m_isEffCompleted = true;
      }
      
      private function onCompleted() : void
      {
         var _loc1_:SoulSlotData = null;
         TweenControl.getInstance().removeTween(this);
         if(GameData.me.canGPLevelUp)
         {
            _loc1_ = SoulSlotView.slotData;
            if(_loc1_.ball.soulBallLv == 50 && this.m_state == 0)
            {
               this.m_mcCantLevel.visible = true;
               this.m_mcCantFast.visible = true;
               this.m_levelUpBtn.enabled = false;
               this.m_fastBtn.enabled = false;
            }
            else
            {
               this.m_mcCantLevel.visible = false;
               this.m_mcCantFast.visible = false;
               this.m_levelUpBtn.enabled = true;
               this.m_fastBtn.enabled = true;
            }
         }
         else
         {
            this.m_levelUpBtn.enabled = false;
            this.m_mcCantLevel.visible = true;
            this.m_fastBtn.enabled = false;
            this.m_mcCantFast.visible = true;
         }
         this.m_attrPanel.update();
         this.updateBtnState();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_LocalEvents.removeEventListener(LocalEvent.SOUL_LEVEL_CHANGED,this.onSoulLevelUp);
      }
   }
}

namespace namespace1 = "ui.prompt:IPromptControl";
