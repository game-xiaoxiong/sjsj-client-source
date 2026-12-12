package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class CommonChooseNumItem extends CommonSubUI
   {
      
      private var m_btnSub:SimpleButton;
      
      private var m_btnPlus:SimpleButton;
      
      private var m_txtNum:TextField;
      
      private var m_maxNum:int = 10;
      
      private var m_minNum:int = 0;
      
      private var m_curNum:int;
      
      public function CommonChooseNumItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function set curNum(param1:int) : void
      {
         m_curNum = param1;
         if(m_curNum < m_minNum)
         {
            m_curNum = 0;
         }
         if(m_curNum > m_maxNum)
         {
            m_curNum = m_maxNum;
         }
         resetTxt();
         dispatchEvent(new Event("change"));
      }
      
      private function resetTxt() : void
      {
         m_txtNum.text = StringUtil.format("{0}/{1}",m_curNum,m_maxNum);
      }
      
      public function get curNum() : int
      {
         return m_curNum;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnPlus = m_content["fla_btnPlus"];
         m_btnSub = m_content["fla_btnSub"];
         m_txtNum = m_content["fla_txtNum"];
         m_btnPlus.addEventListener("click",onPlus);
         m_btnSub.addEventListener("click",onSub);
      }
      
      private function onSub(param1:MouseEvent) : void
      {
         curNum = curNum - 1;
      }
      
      private function onPlus(param1:MouseEvent) : void
      {
         curNum = curNum + 1;
      }
      
      public function set minNum(param1:int) : void
      {
         m_minNum = param1;
      }
      
      public function set maxNum(param1:int) : void
      {
         m_maxNum = param1;
         resetTxt();
      }
   }
}

