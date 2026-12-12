package control.map
{
   import animation.*;
   import cfg.*;
   import control.*;
   import data.*;
   import data.map.*;
   import event.*;
   import flash.events.*;
   import flash.geom.*;
   import render.map.*;
   import ui.map.*;
   
   public class MapTipControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:MapTipControl;
      
      public var m_sceneName:SceneTipAnim;
      
      public function MapTipControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("此对象的实例已存在，不允许再次创建。");
         }
         this.init();
      }
      
      public static function getInstance() : MapTipControl
      {
         if(!g_instance)
         {
            g_instance = new MapTipControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_sceneName = new SceneTipAnim();
         Global.g_LocalEvents.addEventListener("switchInstanceAnimationEnd",this.initSceneName);
         Global.g_LocalEvents.addEventListener("switchAreaAnimationEnd",this.initSceneName);
         Global.g_NetEvents.addEventListener("gameInit",this.initSceneName);
         this.initSceneName(new Event(""));
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         if(!MapSwitchInstance.g_isFinishflag)
         {
            return;
         }
         if(this.m_sceneName.complete == false)
         {
            this.m_sceneName.render(param1);
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function initSceneName(param1:Event) : void
      {
         if(param1.type == "gameInit")
         {
            if(!MapSwitchInstance.g_isFinishflag)
            {
               m_sceneName.clean();
               return;
            }
            if(staticCFG.GameArea == 2)
            {
               return;
            }
         }
         var _loc3_:MapData = MapControl.getInstance().mapData;
         var _loc2_:Rectangle = MapRenderControl.getInstance().m_viewRect;
         var _loc4_:String = "";
         if(!_loc3_ || _loc3_.type == 1 || staticCFG.currentFightArea == 3)
         {
            return;
         }
         _loc4_ = getSecondName();
         m_sceneName.reinit(_loc3_.name,_loc4_);
         m_sceneName.x = int(_loc2_.width / 2);
         m_sceneName.y = int(_loc2_.height / 2) - 150;
         Global.g_SceneManager.addChildToScene(m_sceneName,9);
      }
      
      private function getSecondName() : String
      {
         return "";
      }
   }
}

