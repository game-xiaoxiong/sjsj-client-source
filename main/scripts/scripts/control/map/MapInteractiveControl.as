package control.map
{
   import cfg.*;
   import control.*;
   import control.hurt.*;
   import control.map.search.*;
   import control.mouse.*;
   import control.player.*;
   import control.skill.*;
   import data.*;
   import event.GameEvent;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import render.*;
   import render.map.*;
   import render.role.*;
   import render.sceneEffect.*;
   import ui.profile.RoleInfoManager;
   import ui.uiEffect.*;
   
   public class MapInteractiveControl
   {
      
      private static var g_instance:MapInteractiveControl;
      
      private var m_lastGameArea:int = -1;
      
      private var testHitBitmapData:BitmapData = new BitmapData(1,1,true,0);
      
      private var testHitMatrix:Matrix = new Matrix();
      
      private var testHitFileRect:Rectangle = new Rectangle(0,0,1,1);
      
      public function MapInteractiveControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         this.init();
      }
      
      public static function getInstance() : MapInteractiveControl
      {
         if(g_instance == null)
         {
            g_instance = new MapInteractiveControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
      }
      
      private function drawMouseDownPoint(param1:int, param2:int) : Boolean
      {
         var _loc3_:Rectangle = MapRenderControl.getInstance().m_viewRect;
         var _loc4_:Number = _loc3_.x + param1;
         var _loc5_:Number = _loc3_.y + param2;
         this.testHitBitmapData.fillRect(this.testHitFileRect,0);
         this.testHitMatrix.identity();
         this.testHitMatrix.translate(-_loc4_,-_loc5_);
         this.testHitBitmapData.draw(Global.g_SceneManager.m_layer_sprite,this.testHitMatrix);
         return Boolean(this.testHitBitmapData.getPixel32(0,0));
      }
      
      public function onBackgroundDown(param1:MouseEvent) : void
      {
      }
      
      private function startGo(param1:Number, param2:int) : void
      {
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc2_:RoleData = null;
         var _loc7_:Player = null;
         var _loc8_:Monster = null;
         var _loc6_:IRenderItem = null;
         var _loc3_:Array = Global.g_SceneManager.m_layer_sprite.getObjectsUnderPoint(new Point(param1.stageX,param1.stageY));
         if(_loc3_.length > 0)
         {
            _loc5_ = _loc3_.length - 1;
            _loc4_ = _loc3_[_loc5_];
            while(_loc4_ is ItemDecoration)
            {
               _loc5_--;
               _loc4_ = _loc3_[_loc5_];
            }
            if(_loc4_ == null)
            {
               _loc5_++;
               _loc4_ = _loc3_[_loc5_];
            }
            if(_loc4_)
            {
               if(this.drawMouseDownPoint(param1.stageX,param1.stageY) == false)
               {
                  this.startGo(param1.stageX,param1.stageY);
                  return;
               }
               if(_loc4_.parent is Player)
               {
                  _loc7_ = Player(_loc4_.parent);
                  if(_loc7_.select == false)
                  {
                     return;
                  }
                  _loc2_ = _loc7_.data;
                  if(_loc2_.id != GameData.g_id)
                  {
                     RoleInfoManager.updateRole(_loc2_,true);
                     UIEffectManage.setPlayerHighlight(_loc7_);
                  }
                  Global.g_LocalEvents.dispatchEvent(new GameEvent("MONSTER_SELECT_CHANGE",_loc2_));
               }
               else if(_loc4_.parent is Monster)
               {
                  _loc8_ = Monster(_loc4_.parent);
                  if(!_loc8_.select)
                  {
                     return;
                  }
                  _loc2_ = _loc8_.data as RoleData;
                  RoleInfoManager.updateRole(_loc2_,true);
                  UIEffectManage.setPlayerHighlight(_loc8_);
                  Global.g_LocalEvents.dispatchEvent(new GameEvent("MONSTER_SELECT_CHANGE",_loc2_));
                  return;
               }
            }
            if(_loc4_.parent is Player)
            {
               _loc6_ = RolePlayerControl.getInstance().getPlayer(GameData.g_id);
               if(_loc4_.parent == _loc6_)
               {
                  this.startGo(param1.stageX,param1.stageY);
               }
            }
            else if(!(_loc4_ is SceneMousePoint))
            {
               this.startGo(param1.stageX,param1.stageY);
            }
         }
      }
      
      public function get lastGameArea() : int
      {
         return m_lastGameArea;
      }
      
      public function set lastGameArea(param1:int) : void
      {
         m_lastGameArea = param1;
      }
   }
}

