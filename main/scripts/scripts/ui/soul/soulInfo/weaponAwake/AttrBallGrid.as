package ui.soul.soulInfo.weaponAwake
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.easing.TweenUtil;
   
   public class AttrBallGrid extends EventDispatcher
   {
      
      private var m_content:MovieClip;
      
      private var m_uiIndex:int;
      
      private var m_grid:F_absGrid;
      
      private var m_mcEffect:MovieClip;
      
      private var m_prop:PropBaseData;
      
      public function AttrBallGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_uiIndex = param2;
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.addEventListener("mouseOver",onOver);
         m_grid.addEventListener("mouseOut",onOut);
         m_grid.content.buttonMode = true;
         m_grid.addEventListener("click",onClick);
         m_mcEffect = m_content["fla_mcEffect"];
         m_mcEffect.alpha = 0;
         m_mcEffect.mouseChildren = false;
         m_mcEffect.mouseEnabled = false;
      }
      
      public function get prop() : PropBaseData
      {
         return m_prop;
      }
      
      public function set prop(param1:PropBaseData) : void
      {
         m_prop = param1;
         m_grid.addOrUpdateIcon(m_prop);
      }
      
      public function enableGrid(param1:Boolean) : void
      {
         if(param1)
         {
            m_grid.content.filters = [];
         }
         else
         {
            m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("GRID_CLICK"));
      }
      
      public function update() : void
      {
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("GRID_OUT"));
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("GRID_OVER"));
      }
      
      public function light() : void
      {
         TweenUtil.tweenTo(m_mcEffect,0.5,{"alpha":1});
      }
      
      public function extinguish() : void
      {
         TweenUtil.tweenTo(m_mcEffect,0.5,{"alpha":0});
      }
   }
}

