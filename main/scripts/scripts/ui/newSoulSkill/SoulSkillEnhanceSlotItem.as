package ui.newSoulSkill
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   public class SoulSkillEnhanceSlotItem
   {
      
      private var m_mainView:MovieClip;
      
      private var m_index:int;
      
      private var m_currentIndex:int;
      
      private var m_btnList:Vector.<SimpleButton>;
      
      private var m_mcBtn:MovieClip;
      
      private var m_skillStar:MovieClip;
      
      private var m_skillSlot:MovieClip;
      
      private var m_skillIcon:MovieClip;
      
      private var m_enhanceIcon:EnhanceDictIcon;
      
      private var m_data:Array;
      
      public function SoulSkillEnhanceSlotItem(param1:MovieClip, param2:*)
      {
         super();
         m_mainView = param1;
         m_index = param2;
         initUI();
         this.m_mainView.buttonMode = true;
      }
      
      private function initUI() : void
      {
         m_mcBtn = m_mainView["fla_mcBtn"];
         m_mcBtn.gotoAndStop(1);
         m_skillStar = m_mainView["fla_mcSkillStar"];
         m_skillStar.gotoAndStop(1);
         m_skillStar.mouseEnabled = false;
         m_skillStar.visible = false;
         m_skillSlot = m_mainView["fla_mcSkillSlot"];
         m_skillSlot.gotoAndStop(m_index);
         m_skillIcon = m_mainView["fla_skillCiTiao"];
         m_skillIcon.x = 2;
         m_skillIcon.y = 3;
         m_enhanceIcon = new EnhanceDictIcon();
         m_skillIcon.addChild(m_enhanceIcon);
         m_skillIcon.addEventListener("click",onItem);
         m_mainView.addEventListener("mouseOver",onMouseOver);
         m_mainView.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      private function onItem(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().changeEnhanceSkillSlot(m_index);
      }
      
      public function setData(param1:int) : void
      {
         m_currentIndex = param1;
      }
      
      public function update(param1:Array) : void
      {
         m_enhanceIcon.tipWidth = 150;
         m_enhanceIcon.Slot = m_index;
         m_data = param1;
         if(param1.length > 0)
         {
            m_enhanceIcon.update(param1,3);
            if(param1[1] <= 1)
            {
               m_mcBtn.gotoAndStop(1);
            }
            else
            {
               m_mcBtn.gotoAndStop(param1[1]);
            }
            m_skillStar.visible = param1[1] >= 5;
            m_skillStar.gotoAndStop(param1[1] - 4);
         }
         if(m_currentIndex == m_index)
         {
            this.selectState();
         }
         else
         {
            this.cancelState();
         }
      }
      
      private function selectState() : void
      {
         if(m_data != null)
         {
            if(m_data[1] <= 1)
            {
               m_mcBtn.gotoAndStop(8);
            }
            else
            {
               m_mcBtn.gotoAndStop(m_data[1] + 7);
            }
         }
         else
         {
            m_mcBtn.gotoAndStop(8);
         }
      }
      
      private function cancelState() : void
      {
         if(m_data != null)
         {
            if(m_data[1] <= 1)
            {
               m_mcBtn.gotoAndStop(1);
            }
            else
            {
               m_mcBtn.gotoAndStop(m_data[1]);
            }
         }
         else
         {
            m_mcBtn.gotoAndStop(1);
         }
      }
   }
}

