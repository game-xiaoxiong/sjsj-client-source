package uiComponent.movieClip
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import utils.ColorMatrix;
   
   public class F_PictureButton extends Sprite
   {
      
      private var m_bpdContent:BitmapData;
      
      private var m_arrButtonFilter:Array;
      
      private var m_nX:Number = 0;
      
      private var m_nY:Number = 0;
      
      public function F_PictureButton(param1:BitmapData, param2:Number = 0, param3:Number = 0)
      {
         super();
         this.m_bpdContent = param1;
         this.m_nX = param2;
         this.m_nY = param3;
         this.updateDrawBtn();
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         var _loc4_:ColorMatrix = new ColorMatrix();
         _loc4_.adjustBrightness(80);
         this.m_arrButtonFilter = [new ColorMatrixFilter(_loc4_)];
         this.buttonMode = true;
      }
      
      private function updateDrawBtn() : void
      {
         var _loc2_:uint = 0;
         this.graphics.clear();
         this.graphics.beginBitmapFill(this.m_bpdContent);
         var _loc1_:uint = 0;
         while(_loc1_ < this.m_bpdContent.width)
         {
            _loc2_ = 0;
            while(_loc2_ < this.m_bpdContent.height)
            {
               if(Boolean(this.m_bpdContent.getPixel32(_loc1_,_loc2_)))
               {
                  this.graphics.drawRect(_loc1_,_loc2_,1,1);
               }
               _loc2_++;
            }
            _loc1_++;
         }
         this.graphics.endFill();
         this.updatePostion();
      }
      
      public function updateBtn(param1:BitmapData, param2:Number = 0, param3:Number = 0) : void
      {
         this.m_bpdContent = param1;
         this.m_nX = param2;
         this.m_nY = param3;
         this.updateDrawBtn();
      }
      
      public function dispose() : void
      {
         this.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.m_arrButtonFilter = null;
         this.m_bpdContent = null;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.filters = this.m_arrButtonFilter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.filters = null;
      }
      
      private function updatePostion() : void
      {
         this.x = this.m_nX;
         this.y = this.m_nY;
      }
      
      public function changePosition(param1:Number = 0, param2:Number = 0) : void
      {
         this.m_nX = param1;
         this.m_nY = param2;
         this.updatePostion();
      }
   }
}

