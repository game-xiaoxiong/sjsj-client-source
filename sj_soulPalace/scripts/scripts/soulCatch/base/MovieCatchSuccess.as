package soulCatch.base
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class MovieCatchSuccess extends AbsCatchMovie
   {
      
      private var m_prompt:PromptSucessWin;
      
      public function MovieCatchSuccess(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         this.m_prompt = new PromptSucessWin(m_movie["fl_mcCatchPromptWin"],this.onMovieCompleted);
         m_movie.addFrameScript(165,this.updatePrompt);
         m_movie.addFrameScript(m_movie.totalFrames - 1,this.stop);
      }
      
      override public function update() : void
      {
         super.update();
      }
      
      private function updatePrompt() : void
      {
         this.m_prompt.update();
         this.m_prompt.start();
      }
      
      private function stop() : void
      {
         m_movie.stop();
      }
      
      private function onMovieCompleted() : void
      {
         this.hide();
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      override public function play() : void
      {
         super.play();
         this.m_prompt.update();
         this.m_prompt.hide();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_prompt.hide();
      }
   }
}

