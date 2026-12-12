package ui.chat
{
   import animation.ITween;
   import control.map.MapRenderControl;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import render.IRenderItem;
   import ui.base.UIFactory;
   
   public class DialgoBubble extends Sprite implements ITween
   {
      
      private var KEEP_TIME:int = 5000;
      
      private var m_dialgoID:int;
      
      private var m_backgroundShape:Shape;
      
      private var m_dialgoText:TextField;
      
      private var m_dialgoParent:IRenderItem;
      
      private var m_toPoint:Point;
      
      private var m_toDistance:int;
      
      private var m_frameH:Number;
      
      private var m_curTime:int;
      
      public function DialgoBubble(param1:int, param2:int = 5000)
      {
         super();
         this.KEEP_TIME = param2;
         this.m_dialgoID = param1;
         this.initBackground();
         this.m_toPoint = new Point(0,0);
         this.m_toDistance = 10;
      }
      
      private function initBackground() : void
      {
         this.m_backgroundShape = new Shape();
         addChild(this.m_backgroundShape);
         var _loc1_:TextFormat = new TextFormat(null,12,16777215);
         this.m_dialgoText = UIFactory.mkTmpText(0,0,false);
         this.m_dialgoText.defaultTextFormat = _loc1_;
         this.m_dialgoText.tabEnabled = false;
         this.m_dialgoText.wordWrap = true;
         this.m_dialgoText.multiline = true;
         this.m_dialgoText.x = 5;
         this.m_dialgoText.y = 5;
         addChild(this.m_dialgoText);
      }
      
      public function setPoint(param1:Number = 0, param2:Number = 0, param3:int = 10) : void
      {
         this.m_toPoint.x = param1;
         this.m_toPoint.y = param2;
         this.m_toDistance = param3;
      }
      
      public function setDialgoParent(param1:IRenderItem) : void
      {
         if(!param1)
         {
            return;
         }
         this.m_dialgoParent = param1;
         this.m_frameH = this.m_dialgoParent.self.height;
         this.m_dialgoParent.self.addChild(this);
      }
      
      public function set dialgoText(param1:String) : void
      {
         if(!this.m_dialgoParent)
         {
            return;
         }
         this.m_dialgoText.htmlText = param1;
         var _loc2_:Number = this.m_dialgoText.width + 10;
         var _loc3_:Number = this.m_dialgoText.height + 10;
         this.m_backgroundShape.graphics.clear();
         this.m_backgroundShape.graphics.beginFill(0,0.8);
         this.m_backgroundShape.graphics.drawRoundRect(0,0,_loc2_,_loc3_,15,15);
         this.m_backgroundShape.graphics.endFill();
         alpha = 1;
         this.m_curTime = 0;
         this.refresh(0);
         this.drawTriangle();
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Boolean = false;
         this.m_curTime += param1;
         if(this.m_curTime > this.KEEP_TIME)
         {
            alpha -= 0.05;
            if(alpha <= 0)
            {
               dispatchEvent(new Event("complete"));
               return;
            }
         }
         this.m_toPoint.x = 0;
         this.m_toPoint.y = this.m_dialgoParent.h - this.m_frameH + 20;
         x = 0 - this.m_backgroundShape.width / 2;
         y = this.m_toPoint.y - this.m_backgroundShape.height - this.m_toDistance;
         var _loc3_:Rectangle = MapRenderControl.getInstance().m_viewRect;
         if(this.m_dialgoParent.x - this.m_backgroundShape.width / 2 < 0)
         {
            x += this.m_backgroundShape.width / 2 - this.m_dialgoParent.x;
            _loc2_ = true;
         }
         else if(this.m_dialgoParent.x + this.m_backgroundShape.width / 2 > _loc3_.x + _loc3_.width)
         {
            x -= this.m_dialgoParent.x + this.m_backgroundShape.width / 2 - _loc3_.x - _loc3_.width;
            _loc2_ = true;
         }
         if(this.m_dialgoParent.y + y < _loc3_.y)
         {
            y = _loc3_.y - this.m_dialgoParent.y;
         }
         if(_loc2_)
         {
            this.drawTriangle();
         }
      }
      
      private function drawTriangle() : void
      {
         var _loc3_:Number = this.m_backgroundShape.width / 2 - 8;
         var _loc1_:Number = this.m_backgroundShape.height;
         var _loc2_:Number = this.m_backgroundShape.width / 2 + 8;
         var _loc7_:Number = this.m_backgroundShape.height;
         var _loc8_:Point = this.m_dialgoParent.self.localToGlobal(this.m_toPoint);
         var _loc5_:Point = globalToLocal(_loc8_);
         var _loc6_:Number = _loc5_.x;
         var _loc4_:Number = _loc5_.y;
         graphics.clear();
         graphics.beginFill(0,0.8);
         graphics.moveTo(_loc3_,_loc1_);
         graphics.lineTo(_loc6_,_loc4_);
         graphics.lineTo(_loc2_,_loc7_);
         graphics.endFill();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function get bubbleID() : int
      {
         return this.m_dialgoID;
      }
      
      public function destroy() : void
      {
         this.m_backgroundShape = null;
         this.m_dialgoText = null;
         this.m_dialgoParent = null;
         this.m_toPoint = null;
      }
   }
}

