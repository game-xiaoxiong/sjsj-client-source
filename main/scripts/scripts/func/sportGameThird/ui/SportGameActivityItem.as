package func.sportGameThird.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import utils.ImageProcessUtil;
   import wx.core.UIComponent;
   
   public class SportGameActivityItem extends CommonSubUI
   {
      
      private static const HIDE_Y:int = -105;
      
      private static const SHOW_Y:int = 58;
      
      private static const HIDE_H:int = 68;
      
      private static const SHOW_H:int = 220;
      
      private var m_itemBase:SportGameActivityItemBase;
      
      private var m_itemExtend:SportGameActivityItemExtend;
      
      private var m_parent:SportGameActivityPanel;
      
      private var m_iShowIdx:int;
      
      private var m_isExtend:Boolean = false;
      
      public function SportGameActivityItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int, param4:int)
      {
         m_iShowIdx = param4;
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_itemBase = new SportGameActivityItemBase(m_content["fla_mcBase"],m_parentPanel,m_uiIndex,m_iShowIdx);
         m_itemExtend = new SportGameActivityItemExtend(m_content["fla_mcExtend"],m_parentPanel,m_uiIndex,m_iShowIdx);
         m_itemBase.content.addEventListener("click",onMouseClick);
         m_itemBase.content.addEventListener("mouseOver",onMouseOver);
         m_itemBase.content.addEventListener("mouseOut",onMouseOut);
         m_parent = m_parentPanel as SportGameActivityPanel;
         hideExtend();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         m_parent.extendItem(m_uiIndex);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         ImageProcessUtil.getInstance().brightness(m_itemBase.content,0);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         ImageProcessUtil.getInstance().brightness(m_itemBase.content,30);
      }
      
      public function showExtend() : void
      {
         m_itemExtend.y = 58;
         m_isExtend = true;
         m_itemExtend.visible = true;
         m_itemBase.enableClick(false);
         m_itemBase.content.removeEventListener("mouseOver",onMouseOver);
         m_itemBase.content.removeEventListener("mouseOut",onMouseOut);
         ImageProcessUtil.getInstance().brightness(m_itemBase.content,0);
      }
      
      public function hideExtend() : void
      {
         m_itemExtend.y = -105;
         m_isExtend = false;
         m_itemExtend.visible = false;
         m_itemBase.enableClick(true);
         m_itemBase.content.addEventListener("mouseOver",onMouseOver);
         m_itemBase.content.addEventListener("mouseOut",onMouseOut);
      }
      
      public function getSpaceHeight() : int
      {
         if(m_isExtend)
         {
            return 220;
         }
         return 68;
      }
      
      public function resetPosition() : void
      {
         var _loc1_:Vector.<SportGameActivityItem> = m_parent.itemVec;
         var _loc2_:int = m_uiIndex - 1;
         if(_loc2_ <= 0)
         {
            return;
         }
         var _loc3_:SportGameActivityItem = _loc1_[_loc2_ - 1];
         var _loc4_:SportGameActivityItem = _loc1_[_loc2_];
         _loc4_.y = _loc3_.y + _loc3_.getSpaceHeight();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_itemBase.readyToUpdate();
         m_itemExtend.readyToUpdate();
      }
      
      override public function abs_addInit() : void
      {
         super.abs_addInit();
         readyToUpdate();
         m_itemBase.startCountDown();
      }
      
      override public function abs_removeInit() : void
      {
         super.abs_removeInit();
         m_itemBase.endCountDown();
      }
   }
}

