package control.map
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import data.map.DecorationData;
   import data.map.MapData;
   import flash.display.DisplayObject;
   import flash.events.EventDispatcher;
   import func.tiangou.TiangouModule;
   import newFunc.bonFire.BonFireControl;
   import render.IRenderItem;
   import render.map.ItemDecoration;
   import utils.DisplayTool;
   
   public final class MapDecorationControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:MapDecorationControl;
      
      private var m_mapData:MapData;
      
      private var m_items:Array = [];
      
      public function MapDecorationControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : MapDecorationControl
      {
         if(g_instance == null)
         {
            g_instance = new MapDecorationControl();
         }
         return g_instance;
      }
      
      public function switchMap(param1:MapData) : void
      {
         m_mapData = param1;
         if(m_mapData.decorations && m_mapData.decorations.length > 0)
         {
            TweenControl.getInstance().addTween(this);
            setDections(m_mapData.decorations,TiangouModule.skyChange.checkIsDay());
            parseDecorationBlocks(m_mapData.decorations);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function setDections(param1:Array, param2:Boolean = true) : void
      {
         var _loc3_:DecorationData = null;
         var _loc4_:* = null;
         for each(_loc3_ in param1)
         {
            if(!(param2 && (_loc3_.id == 630023 || _loc3_.id == 630033)))
            {
               if(_loc3_.id == 630037)
               {
                  if(BonFireControl.getInstance().isOpen)
                  {
                     addDecoration(_loc3_);
                  }
               }
               else
               {
                  addDecoration(_loc3_);
               }
            }
         }
      }
      
      public function showActivityDecoration(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:DecorationData = null;
         var _loc4_:* = null;
         if(m_mapData.decorations && m_mapData.decorations.length > 0)
         {
            for each(_loc3_ in m_mapData.decorations)
            {
               if(_loc3_.id == param1)
               {
                  if(param2)
                  {
                     if(!checkExitDecoration(_loc3_))
                     {
                        this.addDecoration(_loc3_);
                     }
                  }
                  else
                  {
                     this.removeDecoration(_loc3_);
                  }
                  break;
               }
            }
         }
      }
      
      public function checkExitDecoration(param1:DecorationData) : Boolean
      {
         var _loc4_:* = null;
         var _loc5_:ItemDecoration = null;
         var _loc2_:int = int(m_items.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = m_items[_loc3_] as ItemDecoration;
            if(_loc5_.checkData(param1.id))
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function addDecoration(param1:DecorationData) : void
      {
         var _loc2_:IRenderItem = null;
         _loc2_ = new ItemDecoration(param1);
         _loc2_.refresh(0);
         m_items.push(_loc2_);
         Global.g_SceneManager.addChildToScene(_loc2_ as DisplayObject,3);
         staticCFG.pushSpriteList(_loc2_);
      }
      
      public function removeDecoration(param1:DecorationData) : void
      {
         var _loc4_:IRenderItem = null;
         var _loc5_:ItemDecoration = null;
         var _loc2_:int = int(m_items.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = m_items[_loc3_] as ItemDecoration;
            if(_loc5_.checkData(param1.id))
            {
               _loc4_ = _loc5_ as IRenderItem;
               _loc4_.destroy();
               DisplayTool.removeFromStage(_loc4_ as DisplayObject);
               staticCFG.popSpriteList(_loc4_);
               m_items.splice(_loc3_);
               break;
            }
            _loc3_++;
         }
      }
      
      public function drawDebug() : void
      {
         var _loc3_:IRenderItem = null;
         var _loc1_:int = int(m_items.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = m_items[_loc2_];
            (_loc3_ as ItemDecoration).debug();
            _loc2_++;
         }
      }
      
      public function changeDecorationDraw(param1:Boolean) : void
      {
         var _loc4_:ItemDecoration = null;
         var _loc2_:int = int(m_items.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = m_items[_loc3_] as ItemDecoration;
            _loc4_.changeRes(param1);
            _loc3_++;
         }
      }
      
      public function clear() : void
      {
         var _loc3_:IRenderItem = null;
         var _loc1_:int = int(m_items.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = m_items[_loc2_];
            _loc3_.destroy();
            DisplayTool.removeFromStage(_loc3_ as DisplayObject);
            staticCFG.popSpriteList(_loc3_);
            _loc2_++;
         }
         m_items.length = 0;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:IRenderItem = null;
         var _loc2_:int = int(m_items.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = m_items[_loc3_];
            if(MapRenderControl.getInstance().isDisplayObjectInView(_loc4_ as DisplayObject))
            {
               _loc4_.refresh(param1);
               (_loc4_ as DisplayObject).visible = true;
            }
            else
            {
               (_loc4_ as DisplayObject).visible = false;
            }
            _loc3_++;
         }
      }
      
      private function parseDecorationBlocks(param1:Array) : void
      {
         var _loc2_:DecorationData = null;
         for each(_loc2_ in param1)
         {
            MapGridControl.getInstance().setCellStateByItem(_loc2_.x,_loc2_.y,_loc2_.actionData.m_obstacleW,_loc2_.actionData.m_obstacleH,_loc2_.actionData.m_isBlock);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

