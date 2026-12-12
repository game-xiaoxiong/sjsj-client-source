package func.yecha.ui
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import ui.commonComponent.CommonSwitchPage;
   import wx.core.UIComponent;
   
   public class YechaExchangeHolder extends CommonSwitchPage
   {
      
      public static const PAGE_EXCHANGE:int = 1;
      
      public static const PAGE_SOUL:int = 2;
      
      public function YechaExchangeHolder(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_getCurSubUI(param1:int) : CommonSubUI
      {
         var _loc2_:CommonSubUI = null;
         var _loc3_:MovieClip = null;
         switch(param1 - 1)
         {
            case 0:
               _loc3_ = Global.g_ResourcesManager.getResForDisObj("YechaExchange_Exchange") as MovieClip;
               _loc2_ = new YechaExchangeTab_Exchange(_loc3_,m_parentPanel,0);
               break;
            case 1:
               _loc3_ = Global.g_ResourcesManager.getResForDisObj("YechaExchange_Yecha") as MovieClip;
               _loc2_ = new YechaExchangeTab_Soul(_loc3_,m_parentPanel,0);
         }
         return _loc2_;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
   }
}

