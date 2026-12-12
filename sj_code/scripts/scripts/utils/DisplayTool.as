package utils
{
   import cfg.constCFG;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.display.StageAlign;
   import flash.display.StageScaleMode;
   import flash.filters.DropShadowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import wx.core.UIComponent;
   
   public class DisplayTool
   {
      
      private static var m_mask:Sprite;
      
      public function DisplayTool()
      {
         super();
      }
      
      public static function getMaskWithRect(param1:Number = 0, param2:Number = 0, param3:Number = 0, param4:Number = 0) : Sprite
      {
         if(!m_mask)
         {
            m_mask = new Sprite();
         }
         if(Boolean(m_mask.parent))
         {
            m_mask.parent.removeChild(m_mask);
         }
         m_mask.graphics.clear();
         m_mask.graphics.beginFill(0,0.5);
         m_mask.graphics.drawRect(0,0,constCFG.VIEW_WIDTH,constCFG.VIEW_HEIGHT);
         if(param3 > 0 && param4 > 0)
         {
            m_mask.graphics.drawRect(param1,param2,param3,param4);
         }
         m_mask.graphics.endFill();
         return m_mask;
      }
      
      public static function removeFromStage(param1:DisplayObject) : void
      {
         if(Boolean(param1))
         {
            stopMovieClip(param1);
            if(Boolean(param1.parent))
            {
               param1.parent.removeChild(param1);
            }
         }
      }
      
      public static function centerStageObject(param1:DisplayObject, param2:Stage) : void
      {
         if(Boolean(param1) && Boolean(param2))
         {
            param1.x = int(param2.stageWidth - param1.width >> 1);
            param1.y = int(param2.stageHeight - param1.height >> 1);
         }
      }
      
      public static function formatBaseTextField(param1:TextField, param2:Number = 0, param3:Number = 0, param4:Boolean = true, param5:Boolean = false, param6:String = "dynamic", param7:Boolean = true) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 != 0 && param3 != 0)
         {
            param1.width = param2;
            param1.height = param3;
         }
         param1.border = param4;
         param1.mouseEnabled = param5;
         param1.type = param6;
         param1.tabEnabled = false;
         if(param7)
         {
            param1.filters = [new DropShadowFilter(0,0,0,1,2,2,20)];
         }
      }
      
      public static function initStage(param1:Stage) : void
      {
         param1.align = StageAlign.TOP_LEFT;
         param1.scaleMode = StageScaleMode.NO_SCALE;
         param1.fullScreenSourceRect = new Rectangle(0,0,param1.fullScreenWidth,constCFG.VIEW_HEIGHT);
         param1.frameRate = 29;
      }
      
      public static function removeAllChildren(param1:DisplayObjectContainer) : void
      {
         while(param1.numChildren > 0)
         {
            param1.removeChildAt(0);
         }
      }
      
      public static function stopMovieClip(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:SimpleButton = null;
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         if(param1 is MovieClip)
         {
            _loc2_ = param1 as MovieClip;
            _loc2_.stop();
         }
         else if(param1 is SimpleButton)
         {
            _loc3_ = param1 as SimpleButton;
            stopSimpleButton(_loc3_);
         }
         if(param1 is DisplayObjectContainer)
         {
            _loc4_ = param1 as DisplayObjectContainer;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.numChildren)
            {
               _loc5_ = _loc4_.getChildAt(_loc6_);
               stopMovieClip(_loc5_);
               _loc6_++;
            }
         }
      }
      
      public static function stopSimpleButton(param1:SimpleButton) : void
      {
         if(Boolean(param1.upState))
         {
            stopMovieClip(param1.upState);
         }
         if(Boolean(param1.downState))
         {
            stopMovieClip(param1.downState);
         }
         if(Boolean(param1.overState))
         {
            stopMovieClip(param1.overState);
         }
         if(Boolean(param1.hitTestState))
         {
            stopMovieClip(param1.hitTestState);
         }
      }
      
      public static function playMovieClip(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:SimpleButton = null;
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         if(param1 is MovieClip)
         {
            _loc2_ = param1 as MovieClip;
            _loc2_.play();
         }
         else if(param1 is SimpleButton)
         {
            _loc3_ = param1 as SimpleButton;
            if(Boolean(_loc3_.upState))
            {
               playMovieClip(_loc3_.upState);
            }
         }
         if(param1 is DisplayObjectContainer)
         {
            _loc4_ = param1 as DisplayObjectContainer;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.numChildren)
            {
               _loc5_ = _loc4_.getChildAt(_loc6_);
               playMovieClip(_loc5_);
               _loc6_++;
            }
         }
      }
      
      public static function destroy(param1:Object) : void
      {
         var _loc2_:DisplayObjectContainer = null;
         var _loc3_:Object = null;
         var _loc4_:MovieClip = null;
         var _loc5_:SimpleButton = null;
         var _loc6_:UIComponent = null;
         var _loc7_:DisplayObject = null;
         if(param1 is DisplayObjectContainer)
         {
            _loc2_ = param1 as DisplayObjectContainer;
            while(Boolean(_loc2_.numChildren))
            {
               _loc3_ = _loc2_.getChildAt(0);
               _loc2_.removeChildAt(0);
               if(Boolean(_loc3_))
               {
                  destroy(_loc3_);
               }
            }
         }
         if(param1 is MovieClip)
         {
            _loc4_ = param1 as MovieClip;
            stopMovieClip(_loc4_);
         }
         if(param1 is SimpleButton)
         {
            _loc5_ = param1 as SimpleButton;
            stopMovieClip(_loc5_);
         }
         if(param1 is UIComponent)
         {
            _loc6_ = param1 as UIComponent;
            _loc6_.destroy();
         }
         if(param1 is DisplayObject)
         {
            _loc7_ = param1 as DisplayObject;
            removeFromStage(_loc7_);
         }
         param1 = null;
      }
   }
}

