package func.sports
{
   import animation.ITween;
   import control.TweenControl;
   import control.broadcastControl.BroadcastControl;
   import control.broadcastControl.BroadcastData;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.filters.BlurFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import wx.core.UIComponent;
   
   public class OneAnnounce extends EventDispatcher implements ITween
   {
      
      private static const SCROLL_SPEED:int = 10;
      
      private static const CHANGE_SPEED:int = 1000;
      
      private static const TOTAL_TIME:int = 5000;
      
      private var timeArr:Array = [2500,1500,1000];
      
      private var m_content:MovieClip;
      
      private var m_holder:MovieClip;
      
      private var m_currentTextField:TextField;
      
      private var m_nextTextField:TextField;
      
      private var m_component:UIComponent;
      
      private var m_type:int;
      
      private var m_state:int;
      
      private var m_timeCount:int;
      
      private var m_spriteToDraw:Sprite;
      
      private var m_currentContent:String;
      
      private var m_nextContent:String;
      
      private var m_bitmapData:BitmapData;
      
      private var m_width:Number;
      
      private var m_height:Number;
      
      private var m_realShape:Shape;
      
      public function OneAnnounce(param1:int, param2:MovieClip, param3:UIComponent)
      {
         var _loc4_:TextFormat = null;
         super();
         m_type = param1;
         m_component = param3;
         m_content = param2;
         m_holder = m_content["fla_mcAnnouceHolder"] as MovieClip;
         m_width = m_holder.width;
         m_height = m_holder.height;
         m_spriteToDraw = new Sprite();
         m_currentTextField = new TextField();
         m_nextTextField = new TextField();
         if(m_type == 0)
         {
            _loc4_ = new TextFormat("宋体",12,16777164);
            m_currentTextField.defaultTextFormat = _loc4_;
            m_nextTextField.defaultTextFormat = _loc4_;
            m_currentTextField.filters = [new GlowFilter(0,1,2,2)];
            m_nextTextField.filters = [new GlowFilter(0,1,2,2)];
         }
         else
         {
            _loc4_ = new TextFormat("宋体",14,16777164);
            m_currentTextField.defaultTextFormat = _loc4_;
            m_currentTextField.alpha = 0.7;
            m_nextTextField.defaultTextFormat = _loc4_;
            m_nextTextField.alpha = 0.7;
            m_currentTextField.filters = [new GlowFilter(0,1,2,2)];
            m_nextTextField.filters = [new GlowFilter(0,1,2,2)];
         }
         m_spriteToDraw.addChild(m_currentTextField);
         m_spriteToDraw.addChild(m_nextTextField);
         m_bitmapData = new BitmapData(1000,this.m_height);
         m_realShape = new Shape();
         this.m_holder.addChild(m_realShape);
         m_component.addEventListener("SHOW",onShow);
         m_component.addEventListener("HIDE",onHide);
         if(m_component.isPopUp)
         {
            this.start();
         }
      }
      
      private function onShow(param1:Event) : void
      {
         this.start();
      }
      
      private function onHide(param1:Event) : void
      {
         this.stop();
      }
      
      private function start() : void
      {
         TweenControl.getInstance().addTween(this);
         if(this.m_nextContent)
         {
            this.m_currentContent = this.m_nextContent;
            this.m_nextContent = this.getOneContent();
         }
         else
         {
            this.m_currentContent = this.getOneContent();
            this.m_nextContent = this.getOneContent();
         }
         this.changeBitmap();
      }
      
      private function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(!this.m_currentContent || !this.m_nextContent)
         {
            if(!this.m_currentContent)
            {
               this.m_currentContent = this.getOneContent();
            }
            if(!this.m_nextContent)
            {
               this.m_nextContent = this.getOneContent();
            }
            this.changeBitmap();
         }
         m_timeCount += param1;
         switch(m_state)
         {
            case 0:
               if(m_timeCount > timeArr[0])
               {
                  this.m_timeCount = 0;
                  this.m_state = 1;
                  m_realShape.filters = null;
                  this.changeBitmap();
               }
               break;
            case 1:
               if(m_timeCount > timeArr[1])
               {
                  this.m_timeCount = 0;
                  this.m_state = 2;
                  m_realShape.filters = [new BlurFilter(4,0)];
                  this.changeBitmap();
               }
               break;
            case 2:
               if(m_timeCount > timeArr[2])
               {
                  this.m_currentContent = this.m_nextContent;
                  this.m_nextContent = this.getOneContent();
                  this.m_state = 0;
                  m_realShape.filters = null;
                  this.changeBitmap();
               }
         }
         this.draw();
      }
      
      private function changeBitmap() : void
      {
         if(this.m_currentContent == null)
         {
            return;
         }
         this.m_currentTextField.htmlText = this.m_currentContent;
         m_currentTextField.width = m_currentTextField.textWidth + 5;
         m_nextTextField.htmlText = this.m_nextContent;
         m_nextTextField.width = this.m_nextTextField.textWidth + 5;
         if(this.m_state != 2)
         {
            this.m_nextTextField.visible = false;
         }
         else
         {
            this.m_nextTextField.visible = true;
         }
         if(this.m_currentTextField.width <= this.m_width)
         {
            this.m_currentTextField.x = (this.m_width - this.m_currentTextField.width) / 2;
            if(this.m_nextTextField.width <= this.m_width)
            {
               this.m_nextTextField.x = this.m_width + (this.m_width - this.m_nextTextField.width) / 2;
            }
            else
            {
               this.m_nextTextField.x = this.m_width;
            }
            timeArr[0] = 5000;
            timeArr[1] = 0;
            timeArr[2] = this.m_width * 1000 / 1000;
         }
         else
         {
            this.m_currentTextField.x = 0;
            if(this.m_nextTextField.width <= this.m_width)
            {
               this.m_nextTextField.x = this.m_currentTextField.width + (this.m_width - this.m_nextTextField.width) / 2;
            }
            else
            {
               this.m_nextTextField.x = this.m_currentTextField.width;
            }
            timeArr[1] = (this.m_currentTextField.width - this.m_width) * 1000 / 10;
            timeArr[0] = 5000 - timeArr[1];
            timeArr[2] = this.m_width * 1000 / 1000;
         }
         this.m_bitmapData = new BitmapData(this.m_nextTextField.x + this.m_nextTextField.width,this.m_height,true,0);
         this.m_bitmapData.draw(this.m_spriteToDraw);
      }
      
      private function draw() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Matrix = new Matrix();
         switch(m_state)
         {
            case 0:
               break;
            case 1:
               _loc1_ = 10 * this.m_timeCount / 1000;
               _loc2_.tx = -_loc1_;
               break;
            case 2:
               _loc1_ = 10 * timeArr[1] / 1000 + 1000 * this.m_timeCount / 1000;
               _loc2_.tx = -_loc1_;
         }
         this.m_realShape.graphics.clear();
         this.m_realShape.graphics.beginBitmapFill(this.m_bitmapData,_loc2_,false);
         this.m_realShape.graphics.drawRect(0,0,this.m_width,this.m_height);
         this.m_realShape.graphics.endFill();
      }
      
      public function destroy() : void
      {
      }
      
      public function getOneContent() : String
      {
         var _loc1_:BroadcastData = BroadcastControl.getInstance().getOneAnnouceData(this.m_type);
         if(_loc1_)
         {
            return _loc1_.getContent();
         }
         return null;
      }
   }
}

