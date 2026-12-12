package ui.newSoulSkill
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class SoulSkillEnhanceCardItem extends F_displayPlugin
   {
      
      private static var FONT_COLOR:Array = ["#FFFFFF","#FFFFFF","#00FF00","#29C5FF","#9900FF","#FF6600","#FF6600","#FF6600"];
      
      private var m_content:MovieClip;
      
      private var m_fontSide:MovieClip;
      
      private var m_nullSide:MovieClip;
      
      private var m_mcWish:MovieClip;
      
      private var m_mcStarType:MovieClip;
      
      private var m_mcCiTiao:MovieClip;
      
      private var m_btnRepalce:F_button;
      
      private var m_mcGoldLighter:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcHolder:MovieClip;
      
      private var m_enhanceIcon:EnhanceDictIcon;
      
      private var m_cardIndex:int;
      
      private var m_data:Array;
      
      private var frame:int = 1;
      
      private var frame_lighter:int = 1;
      
      public function SoulSkillEnhanceCardItem(param1:MovieClip, param2:int)
      {
         super(param1);
         this.m_content = param1;
         this.m_cardIndex = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_fontSide = m_content["fla_mcFrontSide"];
         m_nullSide = m_content["fla_mcNullSide"];
         m_nullSide.visible = false;
         m_mcHolder = m_fontSide["fla_mcHolder"] as MovieClip;
         m_mcHolder.gotoAndStop(1);
         m_mcWish = m_fontSide["fla_mcWish"] as MovieClip;
         m_mcWish.visible = false;
         m_mcStarType = m_fontSide["fla_mcStarType"] as MovieClip;
         m_mcStarType.gotoAndStop(1);
         m_mcStarType.visible = false;
         m_mcCiTiao = m_fontSide["fla_mcCiTiao"] as MovieClip;
         m_enhanceIcon = new EnhanceDictIcon();
         m_mcCiTiao.x = 12;
         m_mcCiTiao.y = 25;
         m_mcCiTiao.addChild(m_enhanceIcon);
         m_btnRepalce = new F_button(m_fontSide["fla_btnReplace"] as SimpleButton);
         m_btnRepalce.addEventListener("click",onReplace);
         m_btnRepalce.visible = false;
         m_mcGoldLighter = m_fontSide["fla_mcGoldLighter"] as MovieClip;
         m_mcGoldLighter.mouseEnabled = false;
         m_mcGoldLighter.stop();
         m_txtName = new F_label(m_fontSide["fla_txtName"] as TextField);
         m_fontSide.addEventListener("mouseOver",onMouseOver);
         m_fontSide.addEventListener("mouseOut",onMouseOut);
         m_content.gotoAndStop(1);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_data != null)
         {
            m_mcHolder.gotoAndStop(int(m_data[1] + 7));
            m_btnRepalce.visible = true;
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(m_data != null)
         {
            m_mcHolder.gotoAndStop(m_data[1]);
            m_btnRepalce.visible = false;
         }
      }
      
      private function onReplace(param1:MouseEvent) : void
      {
         var _loc2_:SkillPanelData = SoulSkillControl.getInstance().m_skillPanelData;
         EnhanceSend.requestSaveRepalce(_loc2_.slot,_loc2_.enhanceSkillSlot,m_cardIndex);
      }
      
      private function AnimationStart() : void
      {
         m_content.addEventListener("enterFrame",onEnterFrame);
         m_content.gotoAndStop(1);
         frame = 1;
         frame_lighter = 1;
      }
      
      private function NullSideAnimation() : void
      {
         if(SoulSkillControl.getInstance().flipCard)
         {
            if(m_data == null)
            {
               m_fontSide.visible = false;
               m_nullSide.visible = true;
               m_content.addEventListener("enterFrame",onEnterFrame);
               m_content.gotoAndStop(1);
               frame = 1;
               frame_lighter = 1;
            }
         }
      }
      
      public function resetData() : void
      {
         m_btnRepalce.visible = false;
         m_mcCiTiao.visible = false;
         m_txtName.visible = false;
         m_mcHolder.visible = false;
         m_mcStarType.visible = false;
         m_fontSide.visible = true;
         m_nullSide.visible = false;
         m_content.gotoAndStop(1);
         m_mcGoldLighter.gotoAndStop(1);
         frame = 1;
         frame_lighter = 1;
         m_data = null;
         this.NullSideAnimation();
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = SoulSkillControl.getInstance().currentData;
         m_data = param1;
         if(m_data !== null)
         {
            m_mcCiTiao.visible = true;
            m_txtName.visible = true;
            m_mcHolder.visible = true;
            m_fontSide.visible = true;
            m_nullSide.visible = false;
            m_enhanceIcon.clear();
            m_enhanceIcon.tipWidth = 150;
            m_enhanceIcon.setCurrentData(_loc3_,2);
            m_enhanceIcon.update(param1,2);
            _loc2_ = FONT_COLOR[m_data[1]];
            m_txtName.htmlText = "<font color=\'" + _loc2_ + "\'>" + SoulSkillControl.getInstance().getCiTiaoById(m_data[0]) + "</font>";
            m_mcHolder.gotoAndStop(m_data[1]);
            m_mcStarType.visible = m_data[1] >= 5;
            m_mcStarType.gotoAndStop(m_data[1] - 4);
            m_mcWish.visible = m_data[4] == 1 && !this.isWishSet();
            if(SoulSkillControl.getInstance().flipCard)
            {
               this.AnimationStart();
            }
            else
            {
               m_content.gotoAndStop(m_content.totalFrames);
               if(m_data[1] > SoulSkillControl.getInstance().m_qualityType)
               {
                  m_mcGoldLighter.visible = true;
                  m_mcGoldLighter.gotoAndPlay(m_mcGoldLighter.totalFrames);
               }
               else
               {
                  m_mcGoldLighter.visible = false;
               }
            }
         }
         else
         {
            m_mcGoldLighter.visible = false;
         }
      }
      
      private function isWishSet() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Array = [];
         var _loc2_:Array = SoulSkillControl.getInstance().getKeySolt(m_data[0]);
         if(_loc2_[0] == 1)
         {
            _loc3_ = SoulSkillControl.getInstance().m_xingYuanWishList1;
         }
         else
         {
            _loc3_ = SoulSkillControl.getInstance().m_xingYuanWishList2;
         }
         if(_loc3_[0] != 0)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frame == m_content.totalFrames)
         {
            m_content.gotoAndStop(m_content.totalFrames);
            m_content.removeEventListener("enterFrame",onEnterFrame);
            m_mcGoldLighter.visible = true;
            m_mcGoldLighter.gotoAndPlay(1);
            m_mcGoldLighter.addEventListener("enterFrame",onEnterFrameLighter);
         }
         else
         {
            frame += 1;
            m_content.gotoAndStop(frame);
         }
      }
      
      protected function onEnterFrameLighter(param1:Event) : void
      {
         if(frame_lighter == m_mcGoldLighter.totalFrames)
         {
            m_mcGoldLighter.removeEventListener("enterFrame",onEnterFrameLighter);
            if(m_data && m_data[1] > SoulSkillControl.getInstance().m_qualityType)
            {
               m_mcGoldLighter.gotoAndPlay(1);
            }
         }
         else
         {
            frame_lighter += 1;
            m_mcGoldLighter.gotoAndStop(frame_lighter);
         }
      }
   }
}

