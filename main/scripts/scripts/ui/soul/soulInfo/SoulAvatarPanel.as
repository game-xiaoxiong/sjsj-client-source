package ui.soul.soulInfo
{
   import cfg.constCFG;
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.IconPackage;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import net.protocol.soul.Send;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import ui.room.arena.ArenaController;
   import ui.soul.LackGridPromptMsg;
   import ui.soul.SoulControl;
   import ui.soul.soulForce.ElementIcon;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.DataUtils;
   
   public class SoulAvatarPanel extends F_displayPlugin implements IMIMoveAccept
   {
      
      private static const WEAPON:int = 1;
      
      private static const CLOTHE:int = 2;
      
      private static const RIDE:int = 3;
      
      private var m_mainView:MovieClip;
      
      private var m_soulName:F_label;
      
      private var m_elementIcon:ElementIcon;
      
      private var m_qualityIcon:ResetBitmap;
      
      private var m_iconHolder:MovieClip;
      
      private var m_soulFrame:MovieClip;
      
      private var m_nameBg:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_hitArea:Sprite;
      
      private var m_sealBtn:F_button;
      
      private var m_fightBtn:F_button;
      
      private var m_skillBtn:F_button;
      
      private var m_preSoul:F_button;
      
      private var m_nextSoul:F_button;
      
      private var m_travlerIcon:ResetBitmap;
      
      private var m_tip:F_itemTip;
      
      private var m_travelerSprite:Sprite;
      
      private var m_mcBlue:MovieClip;
      
      private var m_mcPurple:MovieClip;
      
      private var m_mcKuLian:MovieClip;
      
      private var m_mcChaoTuo:MovieClip;
      
      private var m_mcGodBlue:MovieClip;
      
      private var m_mcGodPurple:MovieClip;
      
      public function SoulAvatarPanel(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         iniUI();
      }
      
      private function iniUI() : void
      {
         m_sealBtn = new F_button(m_mainView["fla_btnSeal"]);
         m_fightBtn = new F_button(m_mainView["fla_btnFight"]);
         m_soulName = new F_label(m_mainView["fla_textSoulName"]);
         m_skillBtn = new F_button(m_mainView["fla_btnSkill"]);
         m_iconHolder = m_mainView["fla_mcIconHolder"];
         m_mcBlue = m_mainView["fla_mcBlue"];
         m_mcPurple = m_mainView["fla_mcPurple"];
         m_mcBlue.visible = false;
         m_mcPurple.visible = false;
         m_mcGodBlue = m_mainView["fla_mcGodBule"];
         m_mcGodPurple = m_mainView["fla_mcGodPurple"];
         m_mcGodBlue.visible = false;
         m_mcGodPurple.visible = false;
         m_mcKuLian = m_mainView["fla_mcKuLian"];
         m_mcChaoTuo = m_mainView["fla_mcChaoTuo"];
         m_mcKuLian.visible = false;
         m_mcChaoTuo.visible = false;
         m_avatar = new F_soulFrame(m_mainView["fla_mcAvatarHolder"],true);
         m_soulFrame = m_mainView["fla_mcFrame"];
         m_nameBg = m_mainView["fla_mcNameBg"];
         m_travelerSprite = new Sprite();
         m_travelerSprite.y = 90;
         m_travlerIcon = new ResetBitmap();
         m_travlerIcon.x = -4;
         m_travlerIcon.scaleX = 0.8;
         m_travlerIcon.scaleY = 0.8;
         m_travelerSprite.visible = false;
         m_travelerSprite.addChild(m_travlerIcon);
         m_tip = new F_itemTip(m_travelerSprite);
         m_tip.tipWidth = 180;
         m_elementIcon = new ElementIcon();
         m_elementIcon.y = 45;
         m_qualityIcon = new ResetBitmap();
         m_iconHolder.addChild(m_elementIcon);
         m_iconHolder.addChild(m_qualityIcon);
         m_iconHolder.addChild(m_travelerSprite);
         m_sealBtn.addEventListener("click",onSealBtnClick);
         m_fightBtn.addEventListener("click",onFightBtnClick);
         m_skillBtn.addEventListener("click",onSkillBtnClick);
      }
      
      private function onSkillBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         SoulSkillControl.getInstance().openPanel();
         SoulSkillControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
         var _loc3_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc3_)
         {
            _loc2_ = int(_loc3_.ball.superEvolutionType);
            ZhenZhangLiaoSend.requestSkillRecommend(_loc3_.itemId,1,_loc2_);
         }
      }
      
      private function onSealBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:IPromptMessage = null;
         if(1 > DataBackpackControl.getInstance().getEmptyStationCount())
         {
            _loc2_ = new LackGridPromptMsg();
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         Send.sendSealSoulBall(SoulModel.getInstance().getCurSoulId());
         m_sealBtn.enabled = false;
         SoulControl.getInstance().closePanel();
      }
      
      private function onFightBtnClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:AdventureData = null;
         param1.stopImmediatePropagation();
         if(m_fightBtn.selected)
         {
            return;
         }
         if(RoomControl.getInstance().isReady)
         {
            HintTextControl.getInstance().showMsgById(1609);
            return;
         }
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc2_ && _loc2_.itemId == 10010)
         {
            PromptControl.getInstance().autoDestroyText("该武魂来历不明，没有作战能力。");
            return;
         }
         if(_loc2_.ball.stagePayOver || Boolean(_loc2_.ball.veteranOver))
         {
            PromptControl.getInstance().autoDestroyText("该武魂已过期");
            return;
         }
         if(!RoomControl.getInstance().checkCanChangeSoul(_loc2_))
         {
            return;
         }
         if(AdventureModel.getInstance().checkIsRebirthCommonArea())
         {
            if(_loc2_.ball.soulRebirth == 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂不是转生武魂");
               return;
            }
         }
         if(AdventureModel.getInstance().checkIsBeastWorldCommonArea())
         {
            if(_loc2_.ball.beastId == 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂未携带天命兽");
               return;
            }
            if(_loc2_.ball.soulBallLv != 100)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的出战武魂天命兽未激活");
               return;
            }
         }
         if(RoomControl.getInstance().isInRoom)
         {
            _loc4_ = RoomControl.getInstance().checkCurrentType();
            if(_loc4_ == 2 || _loc4_ == 1 || _loc4_ == 5 || _loc4_ == 7 || _loc4_ == 13)
            {
               _loc3_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
               if(_loc3_)
               {
                  if(_loc2_.ball.soulBallLv < _loc3_.minLevel)
                  {
                     PromptControl.getInstance().autoDestroyText("武魂到达" + _loc3_.minLevel + "级才能出战");
                     return;
                  }
                  if(_loc2_.ball.soulBallLv > _loc3_.maxLevel)
                  {
                     PromptControl.getInstance().autoDestroyText("武魂低于" + _loc3_.maxLevel + "级才能出战");
                     return;
                  }
               }
               if(_loc3_.ilimitZhuan != 0)
               {
                  if(_loc2_.ball.soulRebirth == 0)
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("切换的武魂不是转生武魂");
                     return;
                  }
               }
               if(_loc3_.teamType == 1)
               {
                  if(_loc2_.ball.beastId == 0)
                  {
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂未携带天命兽");
                     return;
                  }
               }
            }
         }
         if(!ArenaController.instance.isCanSwitchSoul(SoulModel.getInstance().getCurSoulId()))
         {
            return;
         }
         Send.sendSwitchSoul(SoulModel.getInstance().getCurSoulId());
         SoulControl.getInstance().closePanel();
      }
      
      private function onPreSoulClick(param1:MouseEvent) : void
      {
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc3_:int = _loc2_;
         _loc2_ = _loc3_ - 1;
         while(_loc2_ != _loc3_)
         {
            if(_loc2_ < 1)
            {
               _loc2_ = 4;
            }
            _loc4_ = SoulModel.getInstance().getSoul(_loc2_);
            if(_loc4_ && _loc4_.ball)
            {
               SoulModel.getInstance().curShowSoul = _loc4_;
               dispatchEvent(new Event("change"));
               return;
            }
            _loc2_--;
         }
      }
      
      private function onNextSoulClick(param1:MouseEvent) : void
      {
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc3_:int = _loc2_;
         _loc2_ = _loc3_ + 1;
         while(_loc2_ != _loc3_)
         {
            if(_loc2_ > 4)
            {
               _loc2_ = 1;
            }
            _loc4_ = SoulModel.getInstance().getSoul(_loc2_);
            if(_loc4_ && _loc4_.ball)
            {
               SoulModel.getInstance().curShowSoul = _loc4_;
               dispatchEvent(new Event("change"));
               return;
            }
            _loc2_++;
         }
      }
      
      public function upateSoulAvatar() : void
      {
         var _loc5_:int = 0;
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(!_loc2_ || !_loc2_.ball)
         {
            return;
         }
         if(_loc2_.ball)
         {
            _loc5_ = int(_loc2_.ball.avatarResId);
         }
         else
         {
            _loc5_ = int(_loc2_.itemId);
         }
         var _loc3_:String = DataSoulAvatarControl.getInstance().getSoulAvata(_loc5_).name;
         if(_loc2_.ball.soulSkinItem > 0)
         {
            m_avatar.resetSoul(_loc2_.ball.id,_loc2_.ball.soulSkinItem);
         }
         else
         {
            m_avatar.resetSoul(_loc5_,_loc2_.ball.soulSkinItem);
         }
         m_soulName.text = _loc3_;
         if(_loc2_.ball.soulRebirth > 0)
         {
            m_soulName.text = "<转生>" + _loc3_;
         }
         if(GameData.me.slotID == _loc2_.slotId)
         {
            m_sealBtn.enabled = false;
            m_fightBtn.enabled = false;
         }
         else
         {
            m_sealBtn.enabled = true;
            m_fightBtn.enabled = true;
         }
         var _loc4_:int = int(DataUtils.getSoulElementType(_loc2_.ball));
         m_elementIcon.update(_loc2_.ball,SoulModel.getInstance().curShowSoul.ball.soulForcePos);
         m_qualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(_loc2_.ball));
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc2_.itemId);
         this.m_mcBlue.visible = false;
         this.m_mcPurple.visible = false;
         this.m_mcGodBlue.visible = false;
         this.m_mcGodPurple.visible = false;
         this.m_mcKuLian.visible = false;
         this.m_mcChaoTuo.visible = false;
         if(_loc1_.isGhost > 0)
         {
            m_soulFrame.gotoAndStop(5);
            m_nameBg.gotoAndStop(2);
            m_qualityIcon.y = -7;
            this.m_mcBlue.visible = _loc2_.ball.quality == 3 && _loc1_.isGhost == 2;
            this.m_mcPurple.visible = _loc2_.ball.quality == 4 && _loc1_.isGhost == 2;
            this.m_mcGodBlue.visible = _loc2_.ball.quality == 3 && _loc1_.isGhost == 1;
            this.m_mcGodPurple.visible = _loc2_.ball.quality == 4 && _loc1_.isGhost == 1;
            this.m_mcKuLian.visible = _loc2_.ball.quality == 3 && _loc1_.isGhost == 3;
            this.m_mcChaoTuo.visible = _loc2_.ball.quality == 4 && _loc1_.isGhost == 3;
         }
         else
         {
            m_soulFrame.gotoAndStop(_loc2_.ball.quality);
            m_nameBg.gotoAndStop(1);
            m_qualityIcon.y = 0;
         }
         if(_loc2_.ball.iTraveler != 2)
         {
            if(_loc2_.ball.iTraveler != 3)
            {
               m_travlerIcon.getBitmapDataByStr("");
               m_tip.tipContent = "";
            }
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         if(_loc2_ && _loc2_ is IconPackage)
         {
            (_loc2_ as IconPackage).doubleClickUse();
            return;
         }
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
   }
}

