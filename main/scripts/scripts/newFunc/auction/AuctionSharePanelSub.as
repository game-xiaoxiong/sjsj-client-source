package newFunc.auction
{
   import flash.display.MovieClip;
   
   public class AuctionSharePanelSub
   {
      
      private var m_mainView:MovieClip;
      
      private var m_gridVec:Vector.<AuctionShareGrid>;
      
      private var m_list:Array;
      
      public function AuctionSharePanelSub(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc2_:AuctionShareGrid = null;
         var _loc1_:int = 0;
         m_gridVec = new Vector.<AuctionShareGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = new AuctionShareGrid(_loc1_,m_mainView["fla_mcActivity" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:AuctionShareGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.m_gridVec.length)
         {
            _loc2_ = this.m_gridVec[_loc1_];
            _loc2_.setData(_loc1_);
            _loc1_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

