package func.kingdom.ui.building
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.miniGame.MiniGameControl;
   
   public class BuildingPanelRest extends BaseBuildingPanel
   {
      
      private var m_mcGame:MovieClip;
      
      private var m_filter:GlowFilter;
      
      public function BuildingPanelRest(param1:MovieClip = null)
      {
         super(10,param1);
         m_filter = new GlowFilter(10040064,1,10,10,3);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         if(m_buildingId > 1000)
         {
            _loc1_ = m_buildingId / 1000;
         }
         else
         {
            _loc1_ = m_buildingId;
         }
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_BuildingLevel_" + NAME_ARR[_loc1_] + "_Mc") as MovieClip;
         m_mcGame = m_mainView["fla_mcGame1"];
         initGameItem(m_mcGame);
      }
      
      private function initGameItem(param1:MovieClip) : void
      {
         param1.buttonMode = true;
         param1.addEventListener("mouseOver",onMouseOver);
         param1.addEventListener("mouseOut",onMouseOut);
         param1.addEventListener("click",onMouseClick);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.filters = [];
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         MiniGameControl.getInstance().openPanel();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.filters = [m_filter];
      }
      
      override public function update(param1:int = 0) : void
      {
      }
   }
}

