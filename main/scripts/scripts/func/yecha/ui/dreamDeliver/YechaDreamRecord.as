package func.yecha.ui.dreamDeliver
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.weddingSnow.WeddingSnowControl;
   import func.weddingSnow.data.WeddingFixShipData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonWindow;
   
   public class YechaDreamRecord extends CommonWindow
   {
      
      private var m_pageControl:CommonPageControl;
      
      private var m_itemVec:Vector.<YechaDreamRecordItem>;
      
      private var m_txtName:TextField;
      
      public function YechaDreamRecord(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_itemVec = new Vector.<YechaDreamRecordItem>();
         m_pageControl = new CommonPageControl(m_mainView,this,0);
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_itemVec.push(new YechaDreamRecordItem(m_mainView["fla_mcRecord" + _loc1_],this,_loc1_));
            m_pageControl.pushPageItem(m_itemVec[_loc1_ - 1]);
            _loc1_++;
         }
         m_txtName = m_mainView["fla_txtName"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingSnow";
         mainViewClass = "WeddingSnow_Record_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         var _loc1_:WeddingFixShipData = WeddingSnowControl.getInstance().dataFixShip;
         m_pageControl.dataLength = _loc1_.showPlayerVec.length;
         m_pageControl.abs_update();
         m_txtName.text = GameData.me.name;
      }
   }
}

