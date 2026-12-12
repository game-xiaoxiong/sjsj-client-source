package debug
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.ui.Keyboard;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class MovieClipCapture
   {
      
      private static var m_stage:Stage;
      
      private static var m_isShow:Boolean;
      
      private static var m_mapTarget2Capture:Dictionary = new Dictionary(true);
      
      private static var m_arrLeakingMovieClip:Array = [];
      
      private var m_target:MovieClip;
      
      private var m_fromButton:SimpleButton;
      
      private var m_preFrame:int = 0;
      
      private var m_startTime:Number = 0;
      
      public function MovieClipCapture(param1:MovieClip, param2:SimpleButton)
      {
         super();
         this.m_target = param1;
         this.m_fromButton = param2;
      }
      
      public static function start(param1:Stage) : void
      {
         if(param1 != null)
         {
            m_stage = param1;
            m_stage.addEventListener(Event.ENTER_FRAME,enterFrameHandler);
            m_stage.addEventListener(MouseEvent.CLICK,onStageClick,true);
            m_stage.addEventListener(MouseEvent.CLICK,onStageClick,false);
            m_stage.addEventListener(KeyboardEvent.KEY_DOWN,onKeyDown);
            m_isShow = true;
         }
      }
      
      public static function stopOrStart() : void
      {
         var _loc1_:Sprite = null;
         var _loc2_:Bitmap = null;
         if(m_isShow)
         {
            for each(_loc1_ in m_arrLeakingMovieClip)
            {
               while(_loc1_.numChildren > 0)
               {
                  _loc2_ = _loc1_.removeChildAt(0) as Bitmap;
                  if(_loc2_ != null)
                  {
                     _loc2_.bitmapData.dispose();
                  }
               }
               _loc1_.parent.removeChild(_loc1_);
               _loc1_.removeEventListener(MouseEvent.CLICK,clearLeakPicture);
            }
            m_arrLeakingMovieClip = [];
            if(Boolean(m_stage))
            {
               m_stage.removeEventListener(Event.ENTER_FRAME,enterFrameHandler);
               m_stage.removeEventListener(MouseEvent.CLICK,onStageClick,true);
               m_stage.removeEventListener(MouseEvent.CLICK,onStageClick,false);
               m_stage.removeEventListener(KeyboardEvent.KEY_DOWN,onKeyDown);
            }
            m_isShow = false;
         }
         else if(Boolean(m_stage))
         {
            m_stage.addEventListener(Event.ENTER_FRAME,enterFrameHandler);
            m_stage.addEventListener(MouseEvent.CLICK,onStageClick,true);
            m_stage.addEventListener(MouseEvent.CLICK,onStageClick,false);
            m_stage.addEventListener(KeyboardEvent.KEY_DOWN,onKeyDown);
            m_isShow = true;
         }
      }
      
      private static function enterFrameHandler(param1:Event) : void
      {
         var _loc2_:MovieClipCapture = null;
         for each(_loc2_ in m_mapTarget2Capture)
         {
            _loc2_.update();
         }
      }
      
      private static function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:Sprite = null;
         if(param1.ctrlKey && param1.keyCode == Keyboard.DELETE)
         {
            for each(_loc2_ in m_arrLeakingMovieClip)
            {
               _loc2_.removeEventListener(MouseEvent.CLICK,clearLeakPicture);
               _loc2_.parent.removeChild(_loc2_);
            }
            m_arrLeakingMovieClip = [];
         }
      }
      
      private static function onStageClick(param1:MouseEvent) : void
      {
         markMovieClip(m_stage,null);
      }
      
      private static function markMovieClip(param1:DisplayObject, param2:SimpleButton) : void
      {
         var _loc3_:SimpleButton = null;
         if(param1 is MovieClip)
         {
            handleMovieClip(param1 as MovieClip,param2);
            markChildren(param1 as MovieClip,param2);
         }
         else if(param1 is SimpleButton)
         {
            _loc3_ = param1 as SimpleButton;
            markMovieClip(_loc3_.upState,_loc3_);
            markMovieClip(_loc3_.overState,_loc3_);
            markMovieClip(_loc3_.downState,_loc3_);
         }
         else if(param1 is DisplayObjectContainer)
         {
            markChildren(param1 as DisplayObjectContainer,param2);
         }
      }
      
      private static function markChildren(param1:DisplayObjectContainer, param2:SimpleButton) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.numChildren)
         {
            markMovieClip(param1.getChildAt(_loc3_),param2);
            _loc3_++;
         }
      }
      
      private static function handleMovieClip(param1:MovieClip, param2:SimpleButton) : void
      {
         var _loc3_:MovieClipCapture = null;
         if(param1 != null && param1.totalFrames > 0 && m_mapTarget2Capture[param1] == null)
         {
            _loc3_ = new MovieClipCapture(param1,param2);
            m_mapTarget2Capture[param1] = _loc3_;
         }
      }
      
      private static function clearCapture(param1:MovieClip) : void
      {
         delete m_mapTarget2Capture[param1];
      }
      
      private static function showLeakPicture(param1:MovieClip) : void
      {
         var _loc2_:Sprite = new Sprite();
         _loc2_.mouseChildren = false;
         _loc2_.buttonMode = true;
         _loc2_.x = 400 + Math.random() * 50 - 100;
         _loc2_.y = 200 + Math.random() * 50 - 100;
         _loc2_.addChild(createBitmap(param1));
         _loc2_.addEventListener(MouseEvent.CLICK,clearLeakPicture);
         m_stage.addChild(_loc2_);
         m_arrLeakingMovieClip.push(_loc2_);
      }
      
      private static function clearLeakPicture(param1:MouseEvent) : void
      {
         var _loc4_:Bitmap = null;
         var _loc2_:Sprite = param1.currentTarget as Sprite;
         while(_loc2_.numChildren > 0)
         {
            _loc4_ = _loc2_.removeChildAt(0) as Bitmap;
            if(_loc4_ != null)
            {
               _loc4_.bitmapData.dispose();
            }
         }
         _loc2_.parent.removeChild(_loc2_);
         _loc2_.removeEventListener(MouseEvent.CLICK,clearLeakPicture);
         var _loc3_:int = m_arrLeakingMovieClip.indexOf(_loc2_);
         if(_loc3_ >= 0)
         {
            m_arrLeakingMovieClip.splice(_loc3_,1);
         }
      }
      
      private static function createBitmap(param1:DisplayObject) : Bitmap
      {
         if(!param1)
         {
            return null;
         }
         var _loc2_:Rectangle = param1.getBounds(param1);
         var _loc3_:int = Math.ceil(_loc2_.width);
         var _loc4_:int = Math.ceil(_loc2_.height);
         var _loc5_:Matrix = new Matrix();
         _loc5_.tx -= _loc2_.x;
         _loc5_.ty -= _loc2_.y;
         _loc3_ = _loc3_ <= 0 ? 1 : _loc3_;
         _loc4_ = _loc4_ <= 0 ? 1 : _loc4_;
         var _loc6_:BitmapData = new BitmapData(_loc3_,_loc4_,true,0);
         _loc6_.draw(param1,_loc5_);
         var _loc7_:Bitmap = new Bitmap(_loc6_);
         _loc7_.scaleX = param1.scaleX;
         _loc7_.scaleY = param1.scaleY;
         return _loc7_;
      }
      
      public function dispose() : void
      {
         clearCapture(this.m_target);
         this.m_target = null;
         this.m_fromButton = null;
      }
      
      public function update() : void
      {
         var _loc1_:DisplayObject = null;
         if(this.m_preFrame == this.m_target.currentFrame)
         {
            this.dispose();
            return;
         }
         this.m_preFrame = this.m_target.currentFrame;
         if(this.m_target.currentFrame != 2)
         {
            return;
         }
         if(this.m_fromButton != null && this.m_fromButton.stage != null)
         {
            return;
         }
         if(this.m_target.stage == null)
         {
            if(this.m_startTime == 0)
            {
               this.m_startTime = getTimer();
            }
            else if(getTimer() - this.m_startTime > 1000)
            {
               showLeakPicture(this.m_target);
               _loc1_ = this.m_target;
               while(Boolean(_loc1_.parent))
               {
                  _loc1_ = _loc1_.parent;
               }
               this.dispose();
            }
         }
      }
   }
}

