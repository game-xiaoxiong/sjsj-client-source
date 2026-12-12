package ui.newTower.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonCheckBox;
   import ui.commonComponent.CommonSubUI;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class NewTowerSelectLayer extends CommonSubUI
   {
      
      private var m_checkBox:CommonCheckBox;
      
      private var m_mcLayer:MovieClip;
      
      public function NewTowerSelectLayer(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_checkBox = new CommonCheckBox(m_content as MovieClip);
         m_checkBox.addEventListener("click",onCheckBoxClick);
         m_mcLayer = m_content["fla_mcLayer"];
         m_mcLayer.gotoAndStop(m_uiIndex);
      }
      
      public function setEnable(param1:Boolean) : void
      {
         m_checkBox.enable = param1;
         if(param1)
         {
            m_content.filters = [];
         }
         else
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      public function checkIsSelect() : Boolean
      {
         return m_checkBox.isSelected;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
   }
}

