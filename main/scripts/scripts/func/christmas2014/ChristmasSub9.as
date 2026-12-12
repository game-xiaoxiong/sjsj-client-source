package func.christmas2014
{
   import control.mall.DiscountMallData;
   import control.mall.MallDataControl;
   import flash.display.DisplayObjectContainer;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class ChristmasSub9 extends CommonSubUI
   {
      
      private var m_pageControl:CommonPageControl;
      
      public function ChristmasSub9(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            m_pageControl.pushPageItem(new ChristmasMallUI(m_content["fla_mcMall" + _loc1_],m_parentPanel,_loc1_));
            _loc1_++;
         }
         m_content["fla_textPageNum"].visible = false;
         m_content["fla_btnPrePage"].visible = false;
         m_content["fla_btnNextPage"].visible = false;
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:Vector.<DiscountMallData> = MallDataControl.getInstance().getSeasonDiscountArr(m_uiIndex);
         m_pageControl.dataLength = _loc1_.length;
         m_pageControl.readyToUpdate(m_uiIndex);
      }
   }
}

