package uiComponent.movieClip
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   
   public class UIMovieGroup extends Sprite
   {
      
      private var m_vectMovie:Vector.<UIMovieProxy>;
      
      private var m_mcResource:MovieClip;
      
      private var m_arrFrames:Array;
      
      private var m_iDrawIval:int;
      
      public function UIMovieGroup(param1:MovieClip, param2:Array = null, param3:int = 3)
      {
         super();
         this.m_mcResource = param1;
         mouseEnabled = false;
         mouseChildren = false;
         this.m_arrFrames = Boolean(param2) ? param2 : [];
         this.m_iDrawIval = param3;
         this.initMCGroup();
      }
      
      private function initMCGroup() : void
      {
         var _loc1_:UIMovieProxy = null;
         var _loc2_:MovieClip = null;
         var _loc3_:Rectangle = null;
         var _loc4_:UIMovieData = null;
         if(!this.m_mcResource)
         {
            return;
         }
         this.m_vectMovie = new Vector.<UIMovieProxy>();
         var _loc5_:int = 0;
         while(true)
         {
            _loc2_ = this.m_mcResource["fla_mcRenderRect" + _loc5_];
            if(!_loc2_)
            {
               break;
            }
            _loc3_ = _loc2_.getBounds(_loc2_);
            _loc3_.x += _loc2_.x;
            _loc3_.y += _loc2_.y;
            this.m_mcResource.removeChild(_loc2_);
            _loc4_ = new UIMovieData(this.m_mcResource,this.m_arrFrames[_loc5_],_loc3_);
            _loc4_.iDrawIval = this.m_iDrawIval;
            _loc1_ = new UIMovieProxy(_loc4_);
            addChild(_loc1_);
            this.m_vectMovie.push(_loc1_);
            _loc5_++;
         }
      }
   }
}

