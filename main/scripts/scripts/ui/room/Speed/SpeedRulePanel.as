package ui.room.Speed
{
   import cfg.Global;
   import cfg.constCFG;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class SpeedRulePanel extends F_window
   {
      
      private var m_mcSpeedOld:MovieClip;
      
      private var m_mcSpeedNew:MovieClip;
      
      public function SpeedRulePanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SpeedOtherRes"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         initType();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SpeedRule_Mc") as MovieClip;
         m_mcSpeedOld = m_mainView["fla_mcSpeedOldRule"];
         m_mcSpeedNew = m_mainView["fla_mcSpeedNew"];
         super.createChildren();
         initType();
      }
      
      private function initType() : void
      {
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
         {
            m_mcSpeedOld.visible = false;
            m_mcSpeedNew.visible = true;
         }
         else
         {
            m_mcSpeedOld.visible = true;
            m_mcSpeedNew.visible = false;
         }
      }
   }
}

