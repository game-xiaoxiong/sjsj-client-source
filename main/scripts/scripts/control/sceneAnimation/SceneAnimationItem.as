package control.sceneAnimation
{
   import flash.display.MovieClip;
   
   public class SceneAnimationItem
   {
      
      private var m_startSpeed:int;
      
      private var m_lastTime:int;
      
      private var m_endSpeed:int;
      
      private var m_movieClip:MovieClip;
      
      private var m_endAsMovieClip:Boolean;
      
      private var m_white:Boolean;
      
      private var m_whiteStart:int;
      
      private var m_whiteTime:int;
      
      private var m_whiteEnd:int;
      
      private var m_showBackGround:Boolean;
      
      public function SceneAnimationItem(param1:int, param2:int, param3:int, param4:Boolean, param5:MovieClip = null, param6:Boolean = false)
      {
         super();
         m_startSpeed = param1;
         m_lastTime = param2;
         m_endSpeed = param3;
         m_movieClip = param5;
         m_endAsMovieClip = param6;
         this.m_showBackGround = param4;
         m_white = false;
      }
      
      public function setWhite(param1:int, param2:int, param3:int) : void
      {
         this.m_white = true;
         m_whiteStart = param1;
         m_whiteTime = param2;
         m_whiteEnd = param3;
      }
      
      public function get startSpeed() : int
      {
         return this.m_startSpeed;
      }
      
      public function get lastTime() : int
      {
         return this.m_lastTime;
      }
      
      public function get endSpeed() : int
      {
         return this.m_endSpeed;
      }
      
      public function get movieClip() : MovieClip
      {
         return this.m_movieClip;
      }
      
      public function get endAsMovieClip() : Boolean
      {
         return this.m_endAsMovieClip;
      }
      
      public function get white() : Boolean
      {
         return this.m_white;
      }
      
      public function destroy() : void
      {
         this.m_movieClip = null;
      }
      
      public function get whiteStart() : int
      {
         return this.m_whiteStart;
      }
      
      public function get whiteTime() : int
      {
         return this.m_whiteTime;
      }
      
      public function get whiteEnd() : int
      {
         return this.m_whiteEnd;
      }
      
      public function get showBackGround() : Boolean
      {
         return this.m_showBackGround;
      }
   }
}

