package func.sportGameThird.ui.subPage
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.protocal.SportSend;
   import uiComponent.F_displayPlugin;
   
   public class SportGameSubCardItem extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcCard:MovieClip;
      
      private var frame:int = 1;
      
      public function SportGameSubCardItem(param1:MovieClip, param2:int)
      {
         super(param1);
         this.m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcCard = m_content["fla_mcSelect"];
         m_mcCard.gotoAndStop(1);
         m_mcCard.visible = false;
         m_content.addEventListener("click",onClick);
      }
      
      private function AnimationStart() : void
      {
         m_content.visible = true;
         m_content.addEventListener("enterFrame",onEnterFrame);
         m_mcCard.visible = false;
         m_mcCard.gotoAndStop(1);
         frame = 1;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         this.updateCardFrame();
         if(frame == m_content.totalFrames)
         {
            m_content.gotoAndStop(m_content.totalFrames);
            m_content.removeEventListener("enterFrame",onEnterFrame);
            m_mcCard.visible = true;
         }
         else
         {
            if(frame > 5)
            {
               m_mcCard.visible = true;
            }
            frame += 1;
            m_content.gotoAndStop(frame);
         }
      }
      
      public function update() : void
      {
         m_content.gotoAndStop(1);
         var _loc2_:int = SportGameThirdControl.getInstance().m_selectGuo;
         var _loc1_:int = SportGameThirdControl.getInstance().m_selectPos;
         if(_loc2_ > 0 && _loc1_ > 0)
         {
            if(SportGameThirdControl.getInstance()._clip)
            {
               AnimationStart();
            }
            else
            {
               this.updateCardFrame();
               m_content.gotoAndStop(m_content.totalFrames);
               m_mcCard.visible = true;
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         SportSend.requestSportsAttendSelctCard(m_index);
      }
      
      private function updateCardFrame() : void
      {
         var _loc6_:int = SportGameThirdControl.getInstance().m_selectGuo;
         var _loc1_:int = SportGameThirdControl.getInstance().m_selectPos;
         var _loc5_:int = SportGameThirdControl.getInstance().m_pos1;
         var _loc4_:int = SportGameThirdControl.getInstance().m_pos2;
         var _loc3_:int = SportGameThirdControl.getInstance().m_pos3;
         var _loc2_:int = SportGameThirdControl.getInstance().m_pos4;
         if(m_index == 1)
         {
            m_mcCard.gotoAndStop(_loc5_);
         }
         if(m_index == 2)
         {
            m_mcCard.gotoAndStop(_loc4_);
         }
         if(m_index == 3)
         {
            m_mcCard.gotoAndStop(_loc3_);
         }
         if(m_index == 4)
         {
            m_mcCard.gotoAndStop(_loc2_);
         }
         if(_loc1_ == m_index)
         {
            m_mcCard.gotoAndStop(_loc6_ + 4);
         }
      }
   }
}

