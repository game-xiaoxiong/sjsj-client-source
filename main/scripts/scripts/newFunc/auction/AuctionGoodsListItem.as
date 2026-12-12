package newFunc.auction
{
   import flash.display.MovieClip;
   
   public class AuctionGoodsListItem
   {
      
      private var m_content:MovieClip;
      
      private var m_gridVec:Vector.<AuctionGoodsGrid>;
      
      public function AuctionGoodsListItem(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:AuctionGoodsGrid = null;
         var _loc1_:int = 0;
         m_gridVec = new Vector.<AuctionGoodsGrid>();
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            _loc2_ = new AuctionGoodsGrid(_loc1_,m_content["fla_mcAuction" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function setData(param1:int, param2:Array) : void
      {
         var _loc4_:AuctionGoodsGrid = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc4_ = m_gridVec[_loc3_];
            _loc4_.setData(param1,param2);
            _loc3_++;
         }
      }
   }
}

