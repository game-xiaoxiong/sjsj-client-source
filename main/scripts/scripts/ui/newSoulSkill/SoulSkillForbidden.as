package ui.newSoulSkill
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import ui.newSoulSkill.forbidden.ForbiddenSkillControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class SoulSkillForbidden
   {
      
      private var m_content:MovieClip;
      
      private var m_btnForbidden1:F_button;
      
      private var m_btnForbidden2:F_button;
      
      private var m_txtSoul1:F_label;
      
      private var m_txtSoul2:F_label;
      
      private var m_btnCancel1:F_button;
      
      private var m_btnCancel2:F_button;
      
      private var m_equipedSkillVec:Vector.<OneEquipedSkill>;
      
      private var m_mcChangeSkillDescribe:MovieClip;
      
      private var m_mcSkillOrbment:OneOrbmentSkillGrid;
      
      private var m_btnChangeOrbment:F_button;
      
      private var m_mcUseEnabled:F_itemTip;
      
      private var m_avatar:ResetBitmap;
      
      private var m_mcSixLevelSkillMovie:MovieClip;
      
      private var m_mcForbiddenType:MovieClip;
      
      public function SoulSkillForbidden(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnForbidden1 = new F_button(m_content["fla_btnForbidden1"] as SimpleButton);
         m_btnForbidden2 = new F_button(m_content["fla_btnForbidden2"] as SimpleButton);
         m_mcForbiddenType = m_content["fla_mcForbiddenType"];
         m_mcForbiddenType.mouseChildren = false;
         m_mcForbiddenType.mouseEnabled = false;
         m_txtSoul1 = new F_label(m_content["fla_txtSkillOwner1"] as TextField);
         m_txtSoul2 = new F_label(m_content["fla_txtSkillOwner2"] as TextField);
         m_btnCancel1 = new F_button(m_content["fla_btnCancel1"] as SimpleButton);
         m_btnCancel2 = new F_button(m_content["fla_btnCancel2"] as SimpleButton);
         this.m_equipedSkillVec = new Vector.<OneEquipedSkill>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_equipedSkillVec.push(new OneEquipedSkill(m_content["fla_mcSkillEquiped" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_mcSkillOrbment = new OneOrbmentSkillGrid(m_content["fla_mcSkillOrbment"] as MovieClip);
         m_btnChangeOrbment = new F_button(m_content["fla_btnChangeOrbment"] as SimpleButton);
         m_mcUseEnabled = new F_itemTip(m_content["fla_mcUseEnabled"] as MovieClip);
         m_mcUseEnabled.tipContent = "该武魂没有镶嵌星魂石，无法获得星魂技能";
         m_avatar = new ResetBitmap();
         (m_content["fla_mcSoulHolder"] as MovieClip).addChild(m_avatar);
         m_mcSixLevelSkillMovie = m_content["fla_mcSixLvelSkill"];
         onSkillMovieEnd();
         m_mcSixLevelSkillMovie.addFrameScript(m_mcSixLevelSkillMovie.totalFrames - 1,onSkillMovieEnd);
         initListener();
      }
      
      private function initListener() : void
      {
         m_btnCancel1.addEventListener("click",onCancel1);
         m_btnCancel2.addEventListener("click",onCancel2);
         m_btnForbidden1.addEventListener("click",onForbidden1);
         m_btnForbidden2.addEventListener("click",onForbidden2);
         m_btnChangeOrbment.addEventListener("click",onOrbmentSkill);
      }
      
      private function onCancel1(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc2_)
         {
            return;
         }
         ForbiddenSkillControl.getInstance().requestCancelSkill(_loc2_.ball.specId,11);
      }
      
      private function onCancel2(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc2_)
         {
            return;
         }
         ForbiddenSkillControl.getInstance().requestCancelSkill(_loc2_.ball.specId,12);
      }
      
      private function onForbidden1(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc2_)
         {
            return;
         }
         ForbiddenSkillControl.getInstance().openPanelList(_loc2_.ball,11);
      }
      
      private function onForbidden2(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc2_)
         {
            return;
         }
         ForbiddenSkillControl.getInstance().openPanelList(_loc2_.ball,12);
      }
      
      private function onOrbmentSkill(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().openOrbmentPanel();
         NewOrbmentControl.getInstance().setCurrentPanel(1);
         NewOrbmentControl.getInstance().changeSlot(SoulSkillControl.getInstance().panelData.slot);
      }
      
      public function resetData(param1:SkillPanelData) : void
      {
         var _loc8_:int = 0;
         var _loc10_:Object = null;
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc11_:PropBaseData = null;
         var _loc12_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc12_)
         {
            m_content.visible = false;
            return;
         }
         var _loc4_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc12_.itemId);
         if(!_loc4_ || _loc4_.soulType != 1)
         {
            m_content.visible = false;
            return;
         }
         var _loc3_:int = ForbiddenSkillControl.getInstance().getIndexOfSoul(_loc4_.itemId);
         m_mcForbiddenType.gotoAndStop(_loc3_ + 1);
         ForbiddenSkillControl.getInstance().requestForbiddenInfo(_loc12_.ball.specId);
         m_content.visible = true;
         var _loc9_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc12_.itemId);
         m_avatar.getBitmapDataByStr(_loc9_.bodyName);
         m_avatar.x = _loc9_.bodyX;
         m_avatar.y = _loc9_.bodyY;
         m_mcSkillOrbment.refresh(param1.slot);
         _loc8_ = 0;
         while(_loc8_ < 4)
         {
            this.m_equipedSkillVec[_loc8_].refresh();
            _loc8_++;
         }
         var _loc5_:Array = _loc12_.ball.orbmentSlotList;
         for each(_loc10_ in _loc5_)
         {
            if(_loc10_.item != 0)
            {
               _loc6_++;
            }
         }
         if(_loc6_ > 0)
         {
            this.m_btnChangeOrbment.visible = true;
            this.m_mcUseEnabled.visible = false;
         }
         else
         {
            this.m_btnChangeOrbment.visible = false;
            this.m_mcUseEnabled.visible = true;
         }
         var _loc7_:Object = ForbiddenSkillControl.getInstance().getForbiddenInfo(_loc12_.ball.specId);
         if(_loc7_ && _loc7_.equipList)
         {
            _loc2_ = _loc7_.equipList[11];
            _loc11_ = GameData.g_goodsList.getItem(_loc2_);
            if(_loc11_)
            {
               m_txtSoul1.text = _loc11_.name;
               m_btnCancel1.visible = true;
            }
            else
            {
               m_txtSoul1.text = "";
               m_btnCancel1.visible = false;
            }
            _loc2_ = _loc7_.equipList[12];
            _loc11_ = GameData.g_goodsList.getItem(_loc2_);
            if(_loc11_)
            {
               m_txtSoul2.text = _loc11_.name;
               m_btnCancel2.visible = true;
            }
            else
            {
               m_txtSoul2.text = "";
               m_btnCancel2.visible = false;
            }
         }
         onSkillMovieEnd();
      }
      
      private function onSkillMovieEnd() : void
      {
         if(m_mcSixLevelSkillMovie == null)
         {
            return;
         }
         m_mcSixLevelSkillMovie.stop();
         m_mcSixLevelSkillMovie.visible = false;
      }
      
      public function onSkillMoviePlay() : void
      {
         if(m_mcSixLevelSkillMovie == null)
         {
            return;
         }
         m_mcSixLevelSkillMovie.gotoAndPlay(1);
         m_mcSixLevelSkillMovie.visible = true;
      }
   }
}

