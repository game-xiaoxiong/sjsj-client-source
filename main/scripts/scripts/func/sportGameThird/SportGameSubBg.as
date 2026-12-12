package func.sportGameThird
{
   import event.ParameterEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SportGameSubBg extends CommonSubUI
   {
      
      private var m_bgPage:MovieClip;
      
      private var m_itemBgVec:Vector.<SportGameItemMallBg> = new Vector.<SportGameItemMallBg>();
      
      public function SportGameSubBg(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_itemBgVec.push(new SportGameItemMallBg(m_content["fla_mcMall" + _loc1_],m_parentPanel,_loc1_));
            m_itemBgVec[_loc1_ - 1].addEventListener("ShowSubPage",onChangePage);
            _loc1_++;
         }
         m_bgPage = m_content["fla_mcBg"];
         m_bgPage.gotoAndStop(1);
      }
      
      private function onChangePage(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         m_bgPage.gotoAndStop(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

