package newFunc.redPacket
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class RedPacketGetList
   {
      
      private var m_content:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 12;
      
      private var m_list:Array;
      
      private var m_mcNoRedPacket:MovieClip;
      
      private var m_redPacketVec:Vector.<RedPacketGrid>;
      
      public function RedPacketGetList(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc3_:RedPacketGrid = null;
         var _loc1_:int = 0;
         var _loc2_:MovieClip = m_content["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_mcNoRedPacket = this.m_content["fla_mcNoRedPacket"];
         m_mcNoRedPacket.visible = false;
         m_redPacketVec = new Vector.<RedPacketGrid>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            _loc3_ = new RedPacketGrid(_loc1_,m_content["fla_mcRedPacket" + _loc1_]);
            m_redPacketVec.push(_loc3_);
            _loc1_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc3_:RedPacketGrid = null;
         var _loc2_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc3_ = m_redPacketVec[_loc2_];
            _loc3_.setData(m_list[_loc2_ + _loc1_]);
            _loc2_++;
         }
      }
      
      public function refresh() : void
      {
         m_list = RedPacketControl.getInstance().redPacketList;
         m_mcNoRedPacket.visible = m_list.length == 0;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = 0;
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         else
         {
            this.m_curPage = 1;
         }
         this.refreshPage();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

