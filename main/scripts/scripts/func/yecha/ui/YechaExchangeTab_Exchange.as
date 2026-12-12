package func.yecha.ui
{
   import control.TimeManage;
   import control.data.DataBackpackControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.yecha.data.YechaExchangeConfigData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class YechaExchangeTab_Exchange extends CommonSubUI
   {
      
      private var m_pageControl:CommonPageControl;
      
      private var m_txtBallNum:F_label;
      
      private var m_mcAd:MovieClip;
      
      public function YechaExchangeTab_Exchange(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_pageControl.pushPageItem(new YechaExchangeItem(m_content["fla_mcExchangeItem" + _loc1_],m_parentPanel,_loc1_));
            _loc1_++;
         }
         m_txtBallNum = new F_label(m_content["fla_txtBallNum"]);
         m_txtBallNum.bold = true;
         m_pageControl.dataLength = YechaExchangeConfigData.getInstance().getDicLength();
         m_mcAd = m_content["fla_mcAd"];
      }
      
      override public function abs_addInit() : void
      {
         super.abs_addInit();
         TimeManage.getInstance().add(5000,changeAd);
      }
      
      private function changeAd() : void
      {
         m_mcAd.play();
      }
      
      override public function abs_removeInit() : void
      {
         super.abs_removeInit();
         TimeManage.getInstance().remove(changeAd);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_txtBallNum.text = DataBackpackControl.getInstance().getCountBySubType(18109).toString();
         m_pageControl.abs_update();
      }
   }
}

