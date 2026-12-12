package func.kingdom.ui
{
   import data.GameData;
   import data.friendData.FriendRoleData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import func.weddingSnow.WeddingSnowControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_page;
   import utils.ColorTool;
   
   public class KingdomFriendPanel
   {
      
      private static const FRIEND_ITEM_COUNT:int = 5;
      
      private var m_content:MovieClip;
      
      private var m_page:F_page;
      
      private var m_tabBar:F_tabBar;
      
      private var m_friendItemVec:Vector.<KingdomFriendItem>;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      public function KingdomFriendPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_page = new F_page(m_content["fla_mcPage"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_content["fla_btnAllFriend"] as SimpleButton,"ALL_FRIEND");
         if(m_content["fla_btnGPFriend"])
         {
            m_content.removeChild(m_content["fla_btnGPFriend"]);
         }
         if(m_content["fla_btnHasGo"])
         {
            m_content.removeChild(m_content["fla_btnHasGo"]);
         }
         m_grid1 = new F_absGrid(0,m_content["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_content["fla_grid2"]);
         m_grid1.visible = false;
         m_grid2.visible = false;
         m_tabBar.selectIndex = 1;
         m_friendItemVec = new Vector.<KingdomFriendItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_friendItemVec.push(new KingdomFriendItem(m_content["fla_mcItem" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_page.addEventListener("change",onPageChange);
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc3_:FriendRoleData = null;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(18115);
         var _loc6_:PropBaseData = GameData.g_propList.getProp(18116);
         _loc2_.curHeapNum = WeddingSnowControl.getInstance().getItemCnt(18115);
         _loc6_.curHeapNum = WeddingSnowControl.getInstance().getItemCnt(18116);
         if(_loc2_.curHeapNum == 0)
         {
            m_grid1.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_grid1.content.filters = [];
         }
         if(_loc6_.curHeapNum == 0)
         {
            m_grid2.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_grid2.content.filters = [];
         }
         m_grid1.addOrUpdateIcon(_loc2_);
         m_grid2.addOrUpdateIcon(_loc6_);
         var _loc8_:Array = GameData.g_friendList.values();
         var _loc7_:int = int(_loc8_.length);
         var _loc1_:int = (_loc7_ + 5 - 1) / 5;
         this.m_page.maxPage = _loc1_;
         var _loc5_:int = int(this.m_page.currentPage);
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc3_ = _loc8_[(_loc5_ - 1) * 5 + _loc4_];
            this.m_friendItemVec[_loc4_].update(_loc3_);
            _loc4_++;
         }
      }
   }
}

