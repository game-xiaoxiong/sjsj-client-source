package ui.room.pkNewRoom.ui
{
   import control.compete.CompeteChannelDataControl;
   import flash.display.DisplayObjectContainer;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class PkSubTypeGroupUI extends CommonSubUI
   {
      
      private var m_subTypeBar:F_tabBar;
      
      private var m_itemTipVec:Vector.<F_itemTip>;
      
      private var m_selectIndex:int;
      
      public function PkSubTypeGroupUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function setVisible(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         m_subTypeBar.setButtonVisible(param1 + 1,param2,param3);
      }
      
      public function get selectIndex() : int
      {
         return m_subTypeBar.selectIndex;
      }
      
      public function set selectIndex(param1:int) : void
      {
         var _loc2_:ItemClickEvent = null;
         if(m_subTypeBar.selectIndex == param1)
         {
            _loc2_ = new ItemClickEvent("itemClick");
            _loc2_.index = param1;
            this.dispatchEvent(_loc2_);
         }
         else
         {
            m_subTypeBar.selectIndex = param1;
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_subTypeBar = new F_tabBar();
         m_itemTipVec = new Vector.<F_itemTip>();
         m_subTypeBar.addEventListener("itemClick",onItemClick);
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            if(!m_content["fla_mcBtnDisable" + _loc1_])
            {
               break;
            }
            m_itemTipVec.push(new F_itemTip(m_content["fla_mcBtnDisable" + _loc1_]));
            _loc2_ = CompeteChannelDataControl.getInstance().getChannelIdBySelectIndex(m_uiIndex,_loc1_);
            m_itemTipVec[_loc1_ - 1].tipContent = CompeteChannelDataControl.getInstance().getChannelInfo(_loc2_);
            m_subTypeBar.pushButton(new F_button(m_content["fla_btnLevel" + _loc1_]));
            if(m_uiIndex == 2)
            {
               m_content["fla_mcBtnDisable3"].visible = false;
               m_content["fla_btnLevel3"].visible = false;
            }
            if(m_uiIndex == 3)
            {
               m_content["fla_mcBtnDisable3"].visible = false;
               m_content["fla_btnLevel3"].visible = false;
               m_content["fla_mcBtnDisable2"].visible = false;
               m_content["fla_btnLevel2"].visible = false;
            }
            _loc1_++;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.dispatchEvent(param1);
      }
   }
}

