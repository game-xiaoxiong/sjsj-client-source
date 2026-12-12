package func.dragonVally.ui.dragonValley
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.dragonVally.DragonVallyModule;
   
   public class DragonPointUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcSos:MovieClip;
      
      private var m_mcSafe:MovieClip;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_todayArr:Array;
      
      private var m_pointId:int;
      
      public function DragonPointUI(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_content.buttonMode = true;
         m_index = param2;
         m_mcSafe = m_content["fla_mcSafe"];
         m_mcSos = m_content["fla_mcSos"];
         m_mcAvatar = m_content["fla_mcDragonAvatar"];
         m_mcSafe.visible = false;
         m_mcSos.visible = false;
         m_todayArr = DragonVallyModule.getInstance().getTodayArr();
         if(m_index <= 3)
         {
            m_pointId = m_todayArr[m_index - 1] + 1;
         }
         else
         {
            m_pointId = m_index + 2;
         }
         updateAvatar();
         updateFlag();
      }
      
      private function updateAvatar() : void
      {
         if(m_index > 3)
         {
            return;
         }
         switch(m_todayArr[m_index - 1])
         {
            case 0:
               m_mcAvatar.gotoAndStop(3);
               break;
            case 1:
               m_mcAvatar.gotoAndStop(1);
               break;
            case 2:
               m_mcAvatar.gotoAndStop(3);
               break;
            case 3:
               m_mcAvatar.gotoAndStop(2);
               break;
            case 4:
               m_mcAvatar.gotoAndStop(4);
         }
      }
      
      public function updateFlag() : void
      {
         var _loc1_:Boolean = false;
         _loc1_ = DragonVallyModule.getInstance().checkIsSafe(m_pointId);
         m_mcSafe.visible = _loc1_;
         m_mcSos.visible = !_loc1_;
         if(!_loc1_)
         {
            m_content.addEventListener("click",onMouseClick);
         }
         else
         {
            m_content.removeEventListener("click",onMouseClick);
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         DragonVallyModule.getInstance().openDialog(m_pointId);
      }
   }
}

