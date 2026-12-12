package control.map
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import control.SceneManager;
   import control.TweenControl;
   import control.map.scroll.ScrollMapAutoHorizontal;
   import control.map.scroll.ScrollMapAutoVertical;
   import control.map.scroll.ScrollMapNormal;
   import data.GameData;
   import data.IroleData;
   import data.map.MapData;
   import data.map.MapLayerData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Rectangle;
   import utils.DisplayTool;
   
   public final class MapRenderControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:MapRenderControl;
      
      private var m_currentMapData:MapData;
      
      private var m_currentLayerScrolls:Array;
      
      public var m_viewRect:Rectangle;
      
      private var m_canvasArr:Array;
      
      private var m_leftCap:int = 450;
      
      private var m_rightCap:int = 450;
      
      private var m_topCap:int = 400;
      
      private var m_bottomCap:int = 100;
      
      private var m_viewChanged:Boolean;
      
      private var m_stop:Boolean;
      
      public var changeDraw:Boolean;
      
      private var m_container:DisplayObjectContainer;
      
      private var m_currentRole:IroleData;
      
      public function MapRenderControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : MapRenderControl
      {
         if(g_instance == null)
         {
            g_instance = new MapRenderControl();
         }
         return g_instance;
      }
      
      public function set currentRole(param1:IroleData) : void
      {
         m_currentRole = param1;
      }
      
      public function get stop() : Boolean
      {
         return m_stop;
      }
      
      public function set stop(param1:Boolean) : void
      {
         m_stop = param1;
      }
      
      private function init() : void
      {
         m_currentLayerScrolls = [];
         m_viewRect = new Rectangle(0,0,1000,560);
         TweenControl.getInstance().addTweenBefore(this);
         m_canvasArr = [];
         drawTempBackgroud();
      }
      
      private function drawTempBackgroud() : void
      {
         Global.g_SceneManager.m_layer_background.graphics.beginFill(0);
         Global.g_SceneManager.m_layer_background.graphics.drawRect(0,0,1000,560);
         Global.g_SceneManager.m_layer_background.graphics.endFill();
      }
      
      public function switchMap(param1:MapData, param2:DisplayObjectContainer = null) : void
      {
         m_currentMapData = param1;
         m_container = param2;
         m_viewRect.x = m_currentMapData.width;
         m_viewRect.y = m_currentMapData.height;
         clearLastMapLayers();
         createScrollLayers();
         refresh(0);
      }
      
      private function createScrollLayers() : void
      {
         var _loc2_:MapLayerData = null;
         var _loc3_:IScrollMap = null;
         var _loc1_:int = m_currentMapData.layers.length - 1;
         while(_loc1_ >= 0)
         {
            _loc2_ = m_currentMapData.layers[_loc1_];
            _loc3_ = getMapScroll(_loc2_);
            _loc3_.bitmapData = LoadingConf.g_resManager.getResForBitmap(_loc2_.img,2,_loc3_,null,_loc2_.filterColor);
            m_currentLayerScrolls.push(_loc3_);
            if(m_canvasArr[_loc1_] == null)
            {
               m_canvasArr[_loc1_] = new Shape();
            }
            if(m_container)
            {
               m_container.addChild(m_canvasArr[_loc1_]);
            }
            else
            {
               Global.g_SceneManager.addChildToScene(m_canvasArr[_loc1_],1);
            }
            _loc3_.addEventListener("change",onMapScrollBitmapDataChange);
            _loc1_--;
         }
      }
      
      public function mapScrollBitmapChange() : void
      {
         var _loc2_:MapLayerData = null;
         var _loc3_:IScrollMap = null;
         var _loc4_:int = 0;
         var _loc1_:int = m_currentMapData.layers.length - 1;
         while(_loc1_ >= 0)
         {
            _loc2_ = m_currentMapData.layers[_loc1_];
            _loc3_ = m_currentLayerScrolls[_loc4_];
            _loc3_.bitmapData = LoadingConf.g_resManager.getResForBitmap(_loc2_.img,2,_loc3_,null,_loc2_.filterColor);
            _loc3_.addEventListener("change",onMapScrollBitmapDataChange);
            _loc1_--;
            _loc4_++;
         }
      }
      
      private function onMapScrollBitmapDataChange(param1:Event) : void
      {
         this.refresh(0);
      }
      
      private function getMapScroll(param1:MapLayerData) : IScrollMap
      {
         if(param1.autoScrollSpeed == 0)
         {
            return new ScrollMapNormal(param1);
         }
         switch(param1.direction)
         {
            case 0:
               return new ScrollMapNormal(param1);
            case 1:
               return new ScrollMapAutoHorizontal(param1,-1);
            case 2:
               return new ScrollMapAutoHorizontal(param1,1);
            case 3:
               return new ScrollMapAutoVertical(param1,-1);
            case 4:
               return new ScrollMapAutoVertical(param1,1);
            default:
               throw Error("没有该地图滚动类型:" + param1.direction);
         }
      }
      
      private function checkViewRect() : void
      {
         var _loc6_:IroleData = null;
         m_viewChanged = false;
         if(m_currentRole)
         {
            _loc6_ = m_currentRole;
         }
         else
         {
            _loc6_ = GameData.me;
         }
         var _loc2_:int = int(_loc6_.x);
         var _loc1_:int = int(_loc6_.y);
         var _loc3_:int = int(_loc6_.h);
         var _loc4_:int = m_viewRect.x;
         var _loc5_:int = m_viewRect.y;
         var _loc7_:int = m_currentMapData.width;
         var _loc8_:int = m_currentMapData.height;
         if(_loc2_ - m_leftCap < _loc4_)
         {
            _loc4_ = _loc2_ - m_leftCap;
         }
         else if(_loc2_ + m_rightCap > _loc4_ + m_viewRect.width)
         {
            _loc4_ = _loc2_ + m_rightCap - m_viewRect.width;
         }
         if(_loc1_ - m_topCap < _loc5_)
         {
            _loc5_ = _loc1_ - m_topCap;
         }
         else if(_loc1_ + m_bottomCap > _loc5_ + m_viewRect.height)
         {
            _loc5_ = _loc1_ + m_bottomCap - m_viewRect.height;
         }
         if(_loc4_ < 0)
         {
            _loc4_ = 0;
         }
         else if(_loc4_ + this.m_viewRect.width > _loc7_)
         {
            _loc4_ = _loc7_ - this.m_viewRect.width;
         }
         if(_loc5_ < 0)
         {
            _loc5_ = 0;
         }
         else if(_loc5_ + m_viewRect.height > _loc8_)
         {
            _loc5_ = _loc8_ - m_viewRect.height;
         }
         if(m_viewRect.x != _loc4_ || m_viewRect.y != _loc5_)
         {
            m_viewChanged = true;
         }
         m_viewRect.x = _loc4_;
         m_viewRect.y = _loc5_;
      }
      
      public function resetViewRect(param1:int, param2:int) : void
      {
         m_viewRect.x = param1;
         m_viewRect.y = param2;
         m_viewChanged = true;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_stop)
         {
            return;
         }
         if(GameData.me == null)
         {
            return;
         }
         if(!m_currentMapData)
         {
            return;
         }
         if(m_currentMapData.type == 0)
         {
            return;
         }
         checkViewRect();
         renderMap(param1);
      }
      
      private function renderMap(param1:int) : void
      {
         var _loc5_:IScrollMap = null;
         var _loc6_:SceneManager = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < m_currentLayerScrolls.length)
         {
            _loc5_ = m_currentLayerScrolls[_loc2_];
            if(this.changeDraw)
            {
               _loc5_.scroll(m_canvasArr[_loc2_].graphics,m_viewRect.x,m_viewRect.y,m_viewRect.width,m_viewRect.height,param1,this.changeDraw);
            }
            else
            {
               _loc5_.scroll(m_canvasArr[_loc2_].graphics,m_viewRect.x,m_viewRect.y,m_viewRect.width,m_viewRect.height,param1,m_viewChanged);
            }
            _loc2_++;
         }
         this.changeDraw = false;
         if(m_viewChanged)
         {
            _loc6_ = Global.g_SceneManager as SceneManager;
            _loc3_ = -m_viewRect.x;
            _loc4_ = -m_viewRect.y;
            _loc6_.m_layer_sprite.x = _loc3_;
            _loc6_.m_layer_sprite.y = _loc4_;
            _loc6_.m_layer_floor.x = _loc3_;
            _loc6_.m_layer_floor.y = _loc4_;
            _loc6_.m_layer_particle.x = _loc3_;
            _loc6_.m_layer_particle.y = _loc4_;
         }
      }
      
      public function isDisplayObjectInView(param1:DisplayObject) : Boolean
      {
         var _loc2_:Rectangle = param1.getRect(param1.parent);
         if(_loc2_.right < m_viewRect.x)
         {
            return false;
         }
         if(_loc2_.left > m_viewRect.right)
         {
            return false;
         }
         return true;
      }
      
      private function clearLastMapLayers() : void
      {
         var _loc2_:IScrollMap = null;
         var _loc1_:int = 0;
         while(_loc1_ < m_currentLayerScrolls.length)
         {
            _loc2_ = m_currentLayerScrolls[_loc1_];
            _loc2_.destroy();
            _loc2_.removeEventListener("change",onMapScrollBitmapDataChange);
            m_canvasArr[_loc1_].graphics.clear();
            if(m_container)
            {
               m_container.removeChild(m_canvasArr[_loc1_]);
            }
            else
            {
               DisplayTool.removeFromStage(m_canvasArr[_loc1_]);
            }
            _loc1_++;
         }
         m_currentLayerScrolls.length = 0;
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

