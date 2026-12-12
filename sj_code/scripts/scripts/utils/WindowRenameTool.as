package utils
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   
   public class WindowRenameTool
   {
      
      public function WindowRenameTool()
      {
         super();
      }
      
      public static function renameToArrOrVec(param1:*, param2:DisplayObjectContainer, param3:String, param4:int, param5:int, param6:Class) : void
      {
         var _loc7_:int = param4;
         while(_loc7_ <= param5)
         {
            param1.push(change(param6,param2[param3 + _loc7_]));
            _loc7_++;
         }
      }
      
      public static function change(param1:Class, param2:DisplayObject) : *
      {
         if(param1 == MovieClip || param1 == SimpleButton || param1 == TextField)
         {
            return param2 as param1;
         }
         if(param1 == F_absGrid)
         {
            return new F_absGrid(0,param2 as MovieClip);
         }
         return new param1(param2);
      }
   }
}

