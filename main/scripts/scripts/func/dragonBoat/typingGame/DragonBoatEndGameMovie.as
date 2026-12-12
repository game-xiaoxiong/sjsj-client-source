package func.dragonBoat.typingGame
{
   import flash.display.MovieClip;
   
   public class DragonBoatEndGameMovie
   {
      
      private var m_mcView:MovieClip;
      
      private var m_vecMovie:Vector.<MovieClip>;
      
      public function DragonBoatEndGameMovie(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         var _loc1_:int = 0;
         m_vecMovie = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_vecMovie.push(m_mcView["fla_mcMovie" + _loc1_]);
            m_vecMovie[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
      }
      
      public function onShowMovie(param1:int) : void
      {
         if(m_vecMovie == null)
         {
            return;
         }
         for each(var _loc2_:MovieClip in m_vecMovie)
         {
            _loc2_.gotoAndStop(1);
         }
         if(m_vecMovie.length > param1)
         {
            m_vecMovie[param1].gotoAndPlay(1);
         }
      }
      
      public function visible(param1:Boolean) : void
      {
         m_mcView.visible = param1;
      }
   }
}

