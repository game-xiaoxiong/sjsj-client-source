package utils
{
   import flash.net.*;
   import flash.system.*;
   
   public class GC
   {
      
      public function GC()
      {
         super();
      }
      
      public static function clear() : void
      {
         GC.run();
      }
      
      public static function run() : void
      {
         var lc1:* = null;
         var lc2:* = null;
         try
         {
            lc1 = new LocalConnection();
            lc2 = new LocalConnection();
            lc1.connect("gcConnection");
            lc2.connect("gcConnection");
         }
         catch(e:Error)
         {
         }
      }
      
      public static function get used() : uint
      {
         return System.totalMemory;
      }
   }
}

