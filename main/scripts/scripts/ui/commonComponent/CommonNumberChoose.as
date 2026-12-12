package ui.commonComponent
{
   import cfg.Global;
   import control.TimeManage;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import wx.core.UIComponent;
   
   public class CommonNumberChoose extends CommonSubUI
   {
      
      private var m_btnMinus:SimpleButton;
      
      private var m_btnPlus:SimpleButton;
      
      private var m_txtNum:CommonInputText;
      
      private var m_curNum:int = 0;
      
      private var m_max:int = 2147483647;
      
      private var m_min:int = 0;
      
      private var m_isDown:int = 0;
      
      private var m_step:int = 1;
      
      private var m_timeGap:int = 100;
      
      private var m_downTime:int = 0;
      
      public function CommonNumberChoose(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get curNum() : int
      {
         if(m_txtNum.getContentStr() == "")
         {
            return 0;
         }
         return int(m_txtNum.getContentStr());
      }
      
      public function set curNum(param1:int) : void
      {
         m_curNum = param1;
         m_txtNum.setText(m_curNum.toString());
      }
      
      public function get min() : int
      {
         return m_min;
      }
      
      public function set min(param1:int) : void
      {
         m_min = param1;
      }
      
      public function get max() : int
      {
         return m_max;
      }
      
      public function set max(param1:int) : void
      {
         m_max = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnMinus = m_content["fla_btnMinus"];
         m_btnPlus = m_content["fla_btnPlus"];
         m_txtNum = new CommonInputText(m_content["fla_textNum"],m_parentPanel,0,"请输入数量");
         m_txtNum.setText("0");
         m_txtNum.updateCallback = checkText;
         m_txtNum.restrict = "0-9";
         m_txtNum.maxChar = 2147483647;
         m_btnMinus.addEventListener("mouseDown",onDownMinus);
         m_btnPlus.addEventListener("mouseDown",onDownPlus);
         Global.g_Stage.addEventListener("mouseUp",onMouseUp);
      }
      
      private function checkText(param1:String) : void
      {
         var _loc2_:int = int(param1);
         if(_loc2_ > m_max)
         {
            curNum = m_max;
         }
         dispatchEvent(new Event("change"));
      }
      
      private function onTextChange(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onDownMinus(param1:MouseEvent) : void
      {
         m_isDown = 2;
         TimeManage.getInstance().add(m_timeGap,onDownChange);
         onDownChange();
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_step = 1;
         TimeManage.getInstance().remove(onDownChange);
         m_downTime = 0;
         m_isDown = 0;
         m_timeGap = 200;
      }
      
      private function onDownPlus(param1:MouseEvent) : void
      {
         m_isDown = 1;
         TimeManage.getInstance().add(m_timeGap,onDownChange);
         onDownChange();
      }
      
      private function onDownChange() : void
      {
         switch(m_isDown - 1)
         {
            case 0:
               m_curNum += m_step;
               if(m_curNum > m_max)
               {
                  m_curNum = m_max;
                  TimeManage.getInstance().remove(onDownChange);
               }
               break;
            case 1:
               m_curNum -= m_step;
               if(m_curNum < m_min)
               {
                  m_curNum = m_min;
                  TimeManage.getInstance().remove(onDownChange);
               }
               break;
            default:
               return;
         }
         m_downTime += m_timeGap;
         if(m_downTime >= 1000)
         {
            TimeManage.getInstance().remove(onDownChange);
            m_step = 100;
            m_timeGap = 100;
            TimeManage.getInstance().add(m_timeGap,onDownChange);
         }
         if(m_downTime >= 2000)
         {
            m_step = 1000;
            m_timeGap = 100;
            TimeManage.getInstance().remove(onDownChange);
            TimeManage.getInstance().add(m_timeGap,onDownChange);
         }
         if(m_downTime >= 3000)
         {
            if(m_isDown == 1)
            {
               m_curNum = m_max;
            }
            else if(m_isDown == 2)
            {
               m_curNum = m_min;
            }
            TimeManage.getInstance().remove(onDownChange);
         }
         if(m_txtNum.getContentStr() != m_curNum.toString())
         {
            m_txtNum.setText(m_curNum.toString());
            dispatchEvent(new Event("change"));
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

