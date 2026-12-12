package data
{
   public class PlatformAuthData
   {
      
      public static var username:String;
      
      public static var time:Number;
      
      public static var fcm:int;
      
      public static var show:int;
      
      public static var sig:String;
      
      public static var url:String;
      
      public static var uid:int = 0;
      
      public static var isMicro:int = 0;
      
      public function PlatformAuthData()
      {
         super();
      }
      
      public static function toString() : String
      {
         return "PlatformAuthData: uid=" + uid + ", username=" + username + ", time=" + time + ", fcm=" + fcm + ", show=" + show + ", sig=" + sig + ", url=" + url;
      }
   }
}

