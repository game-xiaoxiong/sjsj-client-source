package func.barracks.ui
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.protocal.GodCampSend;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class BarracksReward extends F_window
   {
      
      public function BarracksReward()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         hasMask = true;
         m_resourceList = ["Barracks_Jion"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_Reward") as MovieClip;
         var _loc3_:F_absGrid = new F_absGrid(0,m_mainView["fla_mcItem"] as MovieClip);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(23);
         _loc3_.addOrUpdateIcon(_loc1_);
         var _loc2_:SimpleButton = m_mainView["fla_btnCreate"] as SimpleButton;
         _loc2_.addEventListener("click",onClick);
         super.createChildren();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         windowClose();
         GodCampSend.requestMemberReward(3);
      }
   }
}

