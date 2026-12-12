package com.utils
{
   import flash.display.DisplayObject;
   import flash.display.Stage;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GeomUtil
   {
      
      public function GeomUtil()
      {
         super();
      }
      
      public static function center(source:DisplayObject, space:DisplayObject = null) : Point
      {
         var rect:Rectangle = getRect(source,space);
         return Boolean(rect) ? new Point(rect.x + rect.width / 2,rect.y + rect.height / 2) : null;
      }
      
      public static function localRectToContent(rect:Rectangle, source:DisplayObject, target:DisplayObject) : Rectangle
      {
         if(source == target)
         {
            return rect;
         }
         var topLeft:Point = localToContent(rect.topLeft,source,target);
         var bottomRight:Point = localToContent(rect.bottomRight,source,target);
         return new Rectangle(topLeft.x,topLeft.y,bottomRight.x - topLeft.x,bottomRight.y - topLeft.y);
      }
      
      public static function localToContent(pos:Point, source:DisplayObject, target:DisplayObject) : Point
      {
         if(Boolean(target) && Boolean(source))
         {
            return target.globalToLocal(source.localToGlobal(pos));
         }
         if(Boolean(source))
         {
            return source.localToGlobal(pos);
         }
         if(Boolean(target))
         {
            return target.globalToLocal(pos);
         }
         return pos;
      }
      
      public static function getRect(source:DisplayObject, space:DisplayObject = null) : Rectangle
      {
         var stageRect:Rectangle = null;
         var p:Point = null;
         if(!source)
         {
            return null;
         }
         if(source is Stage)
         {
            stageRect = new Rectangle(0,0,(source as Stage).stageWidth,(source as Stage).stageHeight);
            if(Boolean(space))
            {
               return localRectToContent(stageRect,source as DisplayObject,space);
            }
            return stageRect;
         }
         if(!space)
         {
            space = (source as DisplayObject).parent;
         }
         if(source.width == 0 || source.height == 0)
         {
            p = localToContent(new Point(),source,space);
            return new Rectangle(p.x,p.y,0,0);
         }
         if(Boolean(source.scrollRect))
         {
            return localRectToContent(source.scrollRect,source,space);
         }
         return source.getRect(space);
      }
   }
}

