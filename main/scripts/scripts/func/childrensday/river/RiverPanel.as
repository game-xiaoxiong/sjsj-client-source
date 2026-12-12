package func.childrensday.river
{
   import flash.display.MovieClip;
   import func.childrensday.ChildrensDayData;
   import uiComponent.grid.F_absGrid;
   
   public class RiverPanel
   {
      
      public static const REWARD_COUNT:int = 5;
      
      public static const BASCKET_COUNT:int = 4;
      
      private var m_content:MovieClip;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_oneBascketVec:Vector.<OneRiverBascket>;
      
      private var m_mcRiverMove:MovieClip;
      
      public function RiverPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_oneBascketVec = new Vector.<OneRiverBascket>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_oneBascketVec.push(new OneRiverBascket(_loc1_,m_content["fla_mcOneBascket" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_mcRiverMove = m_content["fla_mcRiverMove"] as MovieClip;
         m_mcRiverMove.stop();
         this.visible = false;
      }
      
      public function refresh() : void
      {
         var _loc1_:OneRiverBascket = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = this.m_oneBascketVec[_loc2_];
            _loc1_.setData(ChildrensDayData.riverArr[_loc2_]);
            _loc2_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         var _loc2_:OneRiverBascket = null;
         if(m_content.visible != param1)
         {
            m_content.visible = param1;
            if(!param1)
            {
               m_mcRiverMove.gotoAndStop(1);
               for each(_loc2_ in this.m_oneBascketVec)
               {
                  _loc2_.stopMovieClip();
               }
            }
            else
            {
               m_mcRiverMove.gotoAndPlay(1);
               for each(_loc2_ in this.m_oneBascketVec)
               {
                  _loc2_.startMovieClip();
               }
            }
         }
      }
   }
}

