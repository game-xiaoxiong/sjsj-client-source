package soundPlayer
{
   import flash.media.Sound;
   
   public class SoundTypeConfig
   {
      
      private static var g_soundArr:Array;
      
      private static var g_soundNameArr:Array;
      
      public static const SOUND_START:int = 0;
      
      public static const HIT_NORMAL:int = 0;
      
      public static const HIT_BATI:int = 1;
      
      public static const ACT_SOUND:int = 3;
      
      public static const SOUND_END:int = 1;
      
      public function SoundTypeConfig()
      {
         super();
      }
      
      public static function getSoundNameByType(param1:int) : String
      {
         if(!g_soundArr)
         {
            g_soundArr = [];
            g_soundArr[HIT_NORMAL] = "Hit_Normal";
            g_soundArr[HIT_BATI] = "Hit_BaTi";
         }
         if(Boolean(g_soundArr[param1]))
         {
            return g_soundArr[param1];
         }
         return "";
      }
      
      public static function getSoundDesc(param1:int) : String
      {
         if(!g_soundNameArr)
         {
            g_soundNameArr = [];
            g_soundNameArr[HIT_NORMAL] = "普通受击";
            g_soundNameArr[HIT_BATI] = "霸体受击";
         }
         if(Boolean(g_soundNameArr[param1]))
         {
            return g_soundNameArr[param1];
         }
         return "";
      }
      
      public static function getSoundByType(param1:int) : Sound
      {
         return null;
      }
   }
}

