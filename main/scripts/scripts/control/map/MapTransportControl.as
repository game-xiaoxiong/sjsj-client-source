package control.map
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.data.DataMapControl;
   import data.GameData;
   import data.map.MapData;
   import data.map.TransportData;
   import flash.display.DisplayObject;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import render.IRenderItem;
   import render.map.Transport;
   import ui.loading.FightLoadingControl;
   import utils.DisplayTool;
   
   public final class MapTransportControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:MapTransportControl;
      
      private var m_transports:Dictionary;
      
      private var m_transportXs:Dictionary;
      
      private var m_transportYs:Dictionary;
      
      private var m_mapData:MapData;
      
      public var m_transportDatas:Dictionary;
      
      private var m_enableSwitch:Boolean;
      
      private var m_storyShowSwitch:Boolean = true;
      
      private var m_hideInAdventure:Boolean;
      
      private var m_transportShow:DisplayObject;
      
      public function MapTransportControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : MapTransportControl
      {
         if(g_instance == null)
         {
            g_instance = new MapTransportControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_transportDatas = new Dictionary();
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Transport = null;
         if(!m_enableSwitch)
         {
            return;
         }
         if(!m_storyShowSwitch)
         {
            return;
         }
         for each(_loc2_ in m_transports)
         {
            if(MapRenderControl.getInstance().isDisplayObjectInView(_loc2_.self))
            {
               _loc2_.isInView = true;
            }
            if(_loc2_.visible)
            {
               _loc2_.refresh(param1);
            }
         }
      }
      
      public function set enableSwitch(param1:Boolean) : void
      {
         var _loc2_:IRenderItem = null;
         m_enableSwitch = param1;
         for each(_loc2_ in m_transports)
         {
            (_loc2_ as Transport).hide = !m_enableSwitch;
         }
      }
      
      public function get enableSwitch() : Boolean
      {
         return m_enableSwitch;
      }
      
      public function set storyShowSwitch(param1:Boolean) : void
      {
         var _loc2_:Transport = null;
         m_storyShowSwitch = param1;
         for each(_loc2_ in m_transports)
         {
            _loc2_.storyHide = !m_storyShowSwitch;
         }
      }
      
      private function seeIfShowMapTransport() : void
      {
         if(m_mapData.type != 2)
         {
            enableSwitch = true;
         }
      }
      
      public function showTransport(param1:int) : void
      {
         var _loc2_:Transport = null;
         _loc2_ = m_transports[param1];
         if(!_loc2_)
         {
            enableSwitch = true;
            MapGridControl.getInstance().enableAll();
            return;
         }
         MapGridControl.getInstance().enableLimitSwitch(param1);
         for each(_loc2_ in m_transports)
         {
            if(_loc2_.id == param1)
            {
               _loc2_.hide = false;
               m_enableSwitch = true;
            }
            else
            {
               _loc2_.hide = true;
            }
         }
      }
      
      public function isTransportHide(param1:int) : Boolean
      {
         var _loc2_:Transport = null;
         _loc2_ = m_transports[param1];
         if(_loc2_)
         {
            return _loc2_.hide;
         }
         return true;
      }
      
      public function switchMap(param1:MapData, param2:Dictionary) : void
      {
         var _loc3_:TransportData = null;
         clear();
         m_mapData = param1;
         for each(_loc3_ in param2)
         {
            addTransport(_loc3_);
            filterTransportXY(_loc3_.gridX,_loc3_.gridY,_loc3_.id);
         }
         trace("正在载入场景地图:" + m_mapData.name);
         if(m_mapData.id != 10101)
         {
            FightLoadingControl.getInstance().setSceneName(m_mapData.name);
            trace("将军！走此小道！");
         }
         setTransportXY();
         seeIfShowMapTransport();
         showCommonAreaTransport();
      }
      
      public function showCommonAreaTransport() : void
      {
         var _loc1_:Transport = null;
         if(staticCFG.isCommonArea())
         {
            for each(_loc1_ in m_transports)
            {
               if(_loc1_.id == GameData.me.mapID)
               {
                  _loc1_.hide = false;
                  m_enableSwitch = true;
               }
            }
         }
      }
      
      private function addTransport(param1:TransportData) : void
      {
         var _loc2_:String = null;
         var _loc3_:IRenderItem = m_transports[param1.id];
         if(_loc3_ == null)
         {
            _loc2_ = DataMapControl.getInstance().getSwitchName(param1.id);
            switch(param1.id)
            {
               case 31072:
                  _loc2_ = "狂暴之心";
                  break;
               case 31073:
                  _loc2_ = "智慧之心";
                  break;
               case 31074:
                  _loc2_ = "圣愈之心";
                  break;
               case 31075:
                  _loc2_ = "武圣之心";
                  break;
               case 31078:
                  _loc2_ = "决战之地";
                  break;
               case 23111:
                  _loc2_ = "焚天界-终";
                  break;
               case 23108:
                  _loc2_ = "焚天界-傲";
                  break;
               case 23109:
                  _loc2_ = "焚天界-欲";
                  break;
               case 23107:
                  _loc2_ = "焚天界-贪";
                  break;
               case 23110:
                  _loc2_ = "焚天界-怒";
            }
            _loc3_ = new Transport(param1.id,_loc2_,Global.g_ResourcesManager,DataActionControl.getInstance());
            Global.g_SceneManager.addChildToScene(_loc3_.self,3);
            staticCFG.pushSpriteList(_loc3_);
            m_transports[param1.id] = _loc3_;
            m_transportDatas[param1.id] = param1;
         }
      }
      
      private function setTransportXY() : void
      {
         var _loc2_:IRenderItem = null;
         var _loc1_:String = null;
         for(_loc1_ in m_transports)
         {
            _loc2_ = m_transports[_loc1_];
            _loc2_.x = (m_transportXs[_loc1_].y + m_transportXs[_loc1_].x + 0.5) * MapGridControl.getInstance().mapGridW * 0.5;
            _loc2_.y = (m_transportYs[_loc1_].y + m_transportYs[_loc1_].x + 0.5) * MapGridControl.getInstance().mapGridH * 0.5;
            m_transportDatas[_loc1_].x = _loc2_.x;
            m_transportDatas[_loc1_].y = _loc2_.y;
         }
      }
      
      private function filterTransportXY(param1:int, param2:int, param3:int) : void
      {
         if(m_transportXs[param3] == null)
         {
            m_transportXs[param3] = new Point();
            m_transportXs[param3].x = param1;
            m_transportXs[param3].y = param1;
            m_transportYs[param3] = new Point();
            m_transportYs[param3].x = param2;
            m_transportYs[param3].y = param2;
         }
         else
         {
            if(param1 < m_transportXs[param3].x)
            {
               m_transportXs[param3].x = param1;
            }
            else if(param1 > m_transportXs[param3].y)
            {
               m_transportXs[param3].y = param1;
            }
            if(param2 < m_transportYs[param3].x)
            {
               m_transportYs[param3].x = param2;
            }
            else if(param2 > m_transportYs[param3].y)
            {
               m_transportYs[param3].y = param2;
            }
         }
      }
      
      private function getTransportName(param1:int) : String
      {
         var _loc2_:* = null;
         var _loc7_:String = null;
         var _loc4_:* = 0;
         var _loc3_:* = 0;
         var _loc6_:int = param1;
         _loc2_ = Global.g_ResourcesManager.getResXML("mapName");
         if(_loc2_ == null)
         {
            return "";
         }
         if(staticCFG.GameArea != 1)
         {
            return "";
         }
         var _loc5_:* = _loc2_.item.(@id == _loc6_).@mapName;
         _loc7_ = "";
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc7_ += _loc5_.charAt(_loc4_);
            _loc4_ += 1;
         }
         _loc3_ = staticCFG.GameArea;
         if(_loc2_.item.(@id == _loc6_).@lev != "")
         {
            _loc7_ += "\n" + _loc2_.item.(@id == _loc6_).@lev;
         }
         return _loc7_;
      }
      
      private function clear() : void
      {
         var _loc1_:IRenderItem = null;
         for each(_loc1_ in m_transports)
         {
            _loc1_.destroy();
            DisplayTool.removeFromStage(_loc1_.self);
         }
         m_transportDatas = new Dictionary();
         m_transports = new Dictionary();
         m_transportXs = new Dictionary();
         m_transportYs = new Dictionary();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function addTransportShow(param1:DisplayObject) : void
      {
         m_transportShow = param1;
      }
      
      public function removeTransportShow() : void
      {
         m_transportShow = null;
      }
      
      public function get transportShow() : DisplayObject
      {
         return m_transportShow;
      }
      
      public function destroy() : void
      {
      }
      
      public function hasTransport(param1:int) : Boolean
      {
         if(this.m_transports[param1])
         {
            return true;
         }
         return false;
      }
      
      public function hasAnyTransport() : Boolean
      {
         for each(var _loc1_:Transport in m_transports)
         {
            if(_loc1_)
            {
               return true;
            }
         }
         return false;
      }
   }
}

