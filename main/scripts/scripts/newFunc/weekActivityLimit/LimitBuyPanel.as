package newFunc.weekActivityLimit
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class LimitBuyPanel extends CommonWindow
   {
      
      private static const ITEM_COUNT:int = 3;
      
      private static const BUY_ALL:int = 1;
      
      private static const BUY_SELF:int = 0;
      
      private var m_mainView:MovieClip;
      
      private var m_allItemVec:Vector.<LimitBuyItem>;
      
      private var m_selfItemVec:Vector.<LimitBuyItem>;
      
      public function LimitBuyPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_allItemVec = new Vector.<LimitBuyItem>();
         m_selfItemVec = new Vector.<LimitBuyItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_allItemVec.push(new LimitBuyItem(m_mainView["fla_mcAllItem" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1,1));
            m_selfItemVec.push(new LimitBuyItem(m_mainView["fla_mcSelfItem" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1,0));
            _loc1_++;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         this.m_mainView.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < m_allItemVec.length)
         {
            m_allItemVec[_loc1_].update();
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_selfItemVec.length)
         {
            m_selfItemVec[_loc2_].update();
            _loc2_++;
         }
      }
   }
}

