package ui.sceneMovie
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.load.ResetBitmap;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import ui.effect.ZoomAndMoveAndAlphaTween;
   import ui.mainUI.MainUIContorl;
   
   public class ItemToBackpack extends EventDispatcher implements ITween
   {
      
      public static var m_instance:ItemToBackpack;
      
      private var m_icons:Array;
      
      private var m_currentIcon:ResetBitmap;
      
      private var m_completed:Boolean = true;
      
      private var m_move:ZoomAndMoveAndAlphaTween;
      
      private var m_orgX:Number = 800;
      
      private var m_orgY:Number = 380;
      
      private var m_toPoint:Point;
      
      private var m_orgPoint:Point;
      
      public function ItemToBackpack()
      {
         super();
         if(m_instance)
         {
            throw Error("单例出错");
         }
      }
      
      public static function getInstance() : ItemToBackpack
      {
         if(m_instance == null)
         {
            m_instance = new ItemToBackpack();
         }
         return m_instance;
      }
      
      public function addItem(param1:String, param2:Point = null, param3:Point = null, param4:int = 880) : void
      {
         if(this.m_icons == null)
         {
            this.m_icons = [];
         }
         this.m_icons.push({
            "item":param1,
            "orgPoint":param2,
            "toPoint":param3,
            "time":param4
         });
         this.nextIcon();
      }
      
      private function nextIcon() : void
      {
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:Point = null;
         var _loc1_:Point = null;
         var _loc7_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc6_:Point = null;
         if(this.m_completed == false || !this.m_icons || this.m_icons.length == 0 || !MainUIContorl.getInstance().btnBackpack)
         {
            return;
         }
         _loc3_ = this.m_icons.shift();
         _loc4_ = _loc3_.item;
         _loc5_ = _loc3_.orgPoint;
         _loc1_ = _loc3_.toPoint;
         _loc7_ = int(_loc3_.time);
         if(this.m_currentIcon)
         {
            this.m_currentIcon.getBitmapDataByStr(_loc4_,6);
         }
         else
         {
            this.m_currentIcon = new ResetBitmap(_loc4_,6);
         }
         if(!this.m_currentIcon.parent)
         {
            Global.g_SceneManager.addChildToScene(this.m_currentIcon,9);
         }
         if(!this.m_move)
         {
            this.m_move = new ZoomAndMoveAndAlphaTween();
            this.m_move.addEventListener("complete",this.iconMoveComplete);
         }
         TweenControl.getInstance().addTween(this);
         if(_loc5_ == null)
         {
            this.m_currentIcon.x = this.m_orgX;
            this.m_currentIcon.y = this.m_orgY;
         }
         else
         {
            this.m_currentIcon.x = _loc5_.x;
            this.m_currentIcon.y = _loc5_.y;
         }
         if(_loc1_ == null)
         {
            _loc2_ = MainUIContorl.getInstance().btnBackpack;
            if(_loc2_)
            {
               _loc6_ = new Point(_loc2_.x,_loc2_.y);
            }
            else
            {
               _loc6_ = new Point();
            }
            this.m_toPoint = _loc2_.parent.localToGlobal(_loc6_);
         }
         else
         {
            this.m_toPoint = _loc1_;
         }
         this.m_move.setTarget(this.m_currentIcon);
         this.m_move.setOrgStatus(this.m_currentIcon.x + this.m_currentIcon.width / 2,this.m_currentIcon.y + this.m_currentIcon.height / 2,1,1,1);
         this.m_move.setToStatus(this.m_toPoint.x + 20,this.m_toPoint.y + 20,1,1,1);
         this.m_move.setDuration(_loc7_,_loc7_,_loc7_);
         this.m_move.setStart(true,false,false);
         this.m_completed = false;
      }
      
      private function iconMoveComplete(param1:Event) : void
      {
         this.m_completed = true;
         if(this.m_currentIcon && this.m_currentIcon.parent)
         {
            this.m_currentIcon.parent.removeChild(this.m_currentIcon);
         }
         if(this.m_icons && this.m_icons.length > 0)
         {
            this.nextIcon();
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(this.complete == true)
         {
            return;
         }
         if(this.m_move)
         {
            this.m_move.refresh(param1);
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

