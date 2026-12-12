package com.utils
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class DisplayUtil
   {
      
      public static const DOWN:int = 0;
      
      public static const RIGHT:int = 1;
      
      public static const UP:int = 2;
      
      public static const LEFT:int = 3;
      
      public function DisplayUtil()
      {
         super();
      }
      
      public static function removeAndStop(display:DisplayObject) : void
      {
         if(display == null)
         {
            return;
         }
         if(display.parent != null)
         {
            display.parent.removeChild(display);
         }
         stop(display);
      }
      
      public static function stop(display:DisplayObject) : void
      {
         var button:SimpleButton = null;
         var container:DisplayObjectContainer = null;
         var num:int = 0;
         var i:int = 0;
         if(display is MovieClip)
         {
            MovieClip(display).stop();
         }
         if(display is SimpleButton)
         {
            button = display as SimpleButton;
            if(button.upState is DisplayObjectContainer)
            {
               stop(button.upState);
            }
            if(button.overState is DisplayObjectContainer)
            {
               stop(button.overState);
            }
            if(button.downState is DisplayObjectContainer)
            {
               stop(button.downState);
            }
            if(button.hitTestState is DisplayObjectContainer)
            {
               stop(button.hitTestState);
            }
         }
         else if(display is DisplayObjectContainer)
         {
            container = display as DisplayObjectContainer;
            num = container.numChildren;
            for(i = 0; i < num; i++)
            {
               stop(container.getChildAt(i));
            }
         }
      }
      
      public static function playChild(display:DisplayObject) : void
      {
         var kButton:SimpleButton = null;
         var i:int = 0;
         var iNumChildren:int = 0;
         if(display is DisplayObjectContainer)
         {
            i = 0;
            iNumChildren = DisplayObjectContainer(display).numChildren;
            while(i < iNumChildren)
            {
               play(DisplayObjectContainer(display).getChildAt(i));
               i += 1;
            }
         }
         else if(display is SimpleButton)
         {
            kButton = display as SimpleButton;
            if(kButton.upState is DisplayObjectContainer)
            {
               play(kButton.upState);
            }
            if(kButton.downState is DisplayObjectContainer)
            {
               play(kButton.downState);
            }
            if(kButton.overState is DisplayObjectContainer)
            {
               play(kButton.overState);
            }
            if(kButton.hitTestState is DisplayObjectContainer)
            {
               play(kButton.hitTestState);
            }
         }
      }
      
      public static function play(display:DisplayObject) : void
      {
         if(display is MovieClip)
         {
            MovieClip(display).play();
         }
         playChild(display);
      }
      
      public static function scaleToCenter(source:DisplayObject, container:DisplayObject, gap:int = 0) : void
      {
         var rect:Rectangle = null;
         if(!(Boolean(source.width) && Boolean(source.height)))
         {
            return;
         }
         var sw:Number = (container.width - gap * 2) / source.width;
         var sh:Number = (container.height - gap * 2) / source.height;
         source.scaleX = source.scaleY = Math.min(sw,sh);
         rect = GeomUtil.getRect(source,container);
         if(0 == rect.width)
         {
            rect.width = source.width;
         }
         if(0 == rect.height)
         {
            rect.height = source.height;
         }
         source.x = (container.width - rect.width) / 2;
         source.y = (container.height - rect.height) / 2;
      }
      
      public static function applyGray(display:DisplayObject) : void
      {
         if(display == null)
         {
            return;
         }
         var matrix:Array = [0.33,0.33,0.33,0,0,0.33,0.33,0.33,0,0,0.33,0.33,0.33,0,0,0,0,0,1,0];
         display.filters = [new ColorMatrixFilter(matrix)];
      }
      
      public static function clearGray(display:DisplayObject) : void
      {
         if(display != null)
         {
            display.filters = null;
         }
      }
      
      public static function createBitmap(displayObj:DisplayObject) : Bitmap
      {
         if(!displayObj)
         {
            return null;
         }
         var bounds:Rectangle = displayObj.getBounds(displayObj);
         var rw:int = Math.ceil(bounds.width);
         var rh:int = Math.ceil(bounds.height);
         var matrix:Matrix = new Matrix();
         matrix.tx -= bounds.x;
         matrix.ty -= bounds.y;
         rw = rw <= 0 ? 1 : rw;
         rh = rh <= 0 ? 1 : rh;
         var bmd:BitmapData = new BitmapData(rw,rh,true,0);
         bmd.draw(displayObj,matrix);
         var bmp:Bitmap = new Bitmap(bmd);
         bmp.scaleX = displayObj.scaleX;
         bmp.scaleY = displayObj.scaleY;
         return bmp;
      }
      
      public static function moveToHigh(displayObj:DisplayObject) : void
      {
         var lastIndex:int = 0;
         var parent:DisplayObjectContainer = displayObj.parent;
         if(Boolean(parent))
         {
            lastIndex = parent.numChildren - 1;
            if(parent.getChildIndex(displayObj) < lastIndex)
            {
               parent.setChildIndex(displayObj,lastIndex);
            }
         }
      }
      
      public static function stopLoader(m_kLoader:Loader) : void
      {
         if(m_kLoader == null)
         {
            return;
         }
         try
         {
            if(m_kLoader.hasOwnProperty("unloadAndStop"))
            {
               (m_kLoader as Object).unloadAndStop();
            }
            else
            {
               m_kLoader.unload();
            }
         }
         catch(e:Error)
         {
         }
      }
   }
}

