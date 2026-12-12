package utils.fontStyleFormat
{
   import flash.utils.ByteArray;
   import utils.fontStyleFormat.data.FontStyleData;
   import utils.fontStyleFormat.data.FontStyleDataList;
   
   public class FontStyleReader
   {
      
      private static var s_fontList:FontStyleDataList;
      
      public function FontStyleReader()
      {
         super();
         throw new Error("this is a static class");
      }
      
      public static function read(param1:ByteArray) : void
      {
         s_fontList = new FontStyleDataList();
         param1.uncompress();
         readRecursion(param1);
      }
      
      private static function readRecursion(param1:ByteArray) : void
      {
         var _loc2_:FontStyleData = new FontStyleData();
         _loc2_.readExternal(param1);
         s_fontList.setFontStyleData(_loc2_);
         if(param1.position == param1.length)
         {
            return;
         }
         readRecursion(param1);
      }
      
      public static function getFontList() : FontStyleDataList
      {
         return s_fontList;
      }
   }
}

