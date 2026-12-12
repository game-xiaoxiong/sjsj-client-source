package soulCatch.base
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class MovieCatchFailure extends AbsCatchMovie
   {
      
      public function MovieCatchFailure(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_movie.addFrameScript(m_movie.totalFrames - 1,this.onMovieCompleted);
      }
      
      private function onMovieCompleted() : void
      {
         hide();
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

