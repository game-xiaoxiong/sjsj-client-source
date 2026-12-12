package ui.sceneMovie
{
   import animation.ITween;
   import cfg.Global;
   import control.AbsSceneManager;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   
   public class SceneMovieControl extends EventDispatcher implements ITween
   {
      
      private static var m_instance:SceneMovieControl;
      
      private var m_movies:Array;
      
      private var m_currentMovie:MovieClip;
      
      public function SceneMovieControl()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例出错");
         }
      }
      
      public static function getInstance() : SceneMovieControl
      {
         if(m_instance == null)
         {
            m_instance = new SceneMovieControl();
         }
         return m_instance;
      }
      
      public function addSceneMovie(param1:String, param2:Number = 500, param3:Number = 200) : void
      {
         var _loc4_:Object = null;
         if(!this.m_movies)
         {
            this.m_movies = new Array();
         }
         _loc4_ = new Object();
         _loc4_.name = param1;
         _loc4_.x = param2;
         _loc4_.y = param3;
         this.m_movies.push(_loc4_);
         this.playMovie();
      }
      
      private function playMovie() : void
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         if(Boolean(this.m_currentMovie) || Boolean(this.m_movies == null) || this.m_movies.length == 0)
         {
            return;
         }
         _loc1_ = this.m_movies.shift();
         this.m_currentMovie = Global.g_ResourcesManager.namespace1::getResForDisObj(_loc1_.name) as MovieClip;
         if(this.m_currentMovie == null)
         {
            return;
         }
         this.m_currentMovie.mouseEnabled = false;
         this.m_currentMovie.mouseChildren = false;
         this.m_currentMovie.x = _loc1_.x;
         this.m_currentMovie.y = _loc1_.y;
         this.m_currentMovie.gotoAndPlay(0);
         TweenControl.getInstance().addTween(this);
         Global.g_SceneManager.addChildToScene(this.m_currentMovie,AbsSceneManager.LAYER_ALERT);
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_currentMovie == null)
         {
            return;
         }
         if(this.m_currentMovie.currentFrame >= this.m_currentMovie.totalFrames - 1)
         {
            this.movieComplete();
         }
      }
      
      private function movieComplete() : void
      {
         if(this.m_currentMovie == null)
         {
            return;
         }
         if(Boolean(this.m_currentMovie.parent))
         {
            this.m_currentMovie.parent.removeChild(this.m_currentMovie);
            TweenControl.getInstance().removeTween(this);
         }
         this.m_currentMovie.gotoAndStop(0);
         this.m_currentMovie = null;
         if(Boolean(this.m_movies) && this.m_movies.length != 0)
         {
            this.playMovie();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
