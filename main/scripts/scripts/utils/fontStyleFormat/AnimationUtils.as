package utils.fontStyleFormat
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class AnimationUtils
   {
      
      private static var m_arrPlayMovieClip:Array;
      
      private static var m_callBackFun:Function;
      
      private static var m_curPlayMc:MovieClip;
      
      public function AnimationUtils()
      {
         super();
      }
      
      public static function playMovieClipArray(param1:Array, param2:Function = null) : void
      {
         if(param1.length == 0)
         {
            return;
         }
         m_callBackFun = param2;
         m_arrPlayMovieClip = param1;
         m_curPlayMc = m_arrPlayMovieClip.shift() as MovieClip;
         m_curPlayMc.addFrameScript(m_curPlayMc.totalFrames - 1,onContinue);
         m_curPlayMc.gotoAndPlay(1);
      }
      
      private static function onContinue() : void
      {
         m_curPlayMc.stop();
         if(m_arrPlayMovieClip.length == 0)
         {
            if(m_callBackFun != null)
            {
               m_callBackFun();
            }
            return;
         }
         m_curPlayMc = m_arrPlayMovieClip.shift() as MovieClip;
         m_curPlayMc.addFrameScript(m_curPlayMc.totalFrames - 1,onContinue);
         m_curPlayMc.gotoAndPlay(1);
      }
      
      public static function setNumToSprite(param1:int, param2:Sprite, param3:String = "NSJ_Reward_YellowNum", param4:int = 26, param5:Boolean = true) : void
      {
      }
   }
}

