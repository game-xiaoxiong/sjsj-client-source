package func.newOrbment.StoneShow
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class NewOrbmentStoneShow extends EventDispatcher
   {
      
      public static const SELECT_STONE:String = "SELECT_STONE";
      
      private static const STONE_COUNT:int = 10;
      
      private var m_content:MovieClip;
      
      private var m_mcOneStoneVec:Vector.<NewOrbmentOneStone>;
      
      private var m_mcPage:MovieClip;
      
      private var m_selectType:F_tabBar;
      
      private var m_pageUp:SimpleButton;
      
      private var m_pageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_currentPage:int = 1;
      
      public function NewOrbmentStoneShow(param1:MovieClip, param2:int = 0)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcOneStoneVec = new Vector.<NewOrbmentOneStone>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_mcOneStoneVec.push(new NewOrbmentOneStone(m_content["fla_mcOneStone" + (_loc1_ + 1)] as MovieClip,this));
            _loc1_++;
         }
         m_mcPage = m_content["fla_mcPage"] as MovieClip;
         m_selectType = new F_tabBar();
         m_selectType.pushSimpleBtn(m_content["fla_selectTypeAll"] as SimpleButton);
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_selectType.pushSimpleBtn(m_content["fla_selectType" + (_loc1_ + 1)] as SimpleButton);
            _loc1_++;
         }
         m_pageUp = m_mcPage["fla_btnPageUp"] as SimpleButton;
         m_pageDown = m_mcPage["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mcPage["fla_textPage"] as TextField);
         m_selectType.addEventListener("itemClick",onItemClick);
         m_pageUp.addEventListener("click",onPageUp);
         m_pageDown.addEventListener("click",onPageDown);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = 1;
         this.refresh();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         this.m_currentPage++;
         this.refresh();
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         this.m_currentPage--;
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = this.m_selectType.selectIndex - 1;
         var _loc2_:int = OrbmentModule.getInstance().getStoneCountByType(_loc3_);
         if(_loc2_ == 0)
         {
            _loc4_ = 1;
         }
         else
         {
            _loc4_ = (_loc2_ + 10 - 1) / 10;
         }
         if(this.m_currentPage > _loc4_)
         {
            this.m_currentPage = _loc4_;
            return;
         }
         if(this.m_currentPage < 1)
         {
            this.m_currentPage = 1;
            return;
         }
         this.m_textPage.text = this.m_currentPage + "/" + _loc4_;
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            _loc6_ = (this.m_currentPage - 1) * 10 + _loc5_;
            _loc1_ = OrbmentModule.getInstance().getStoneIdByTypeAndIndex(_loc3_,_loc6_);
            this.m_mcOneStoneVec[_loc5_].resetData(_loc1_);
            _loc5_++;
         }
      }
   }
}

