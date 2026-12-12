package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class CommonProgressBar extends CommonSubUI
   {
      
      public static const TYPE_AUTOMOVE:int = 1;
      
      private var m_type:int;
      
      private var m_maxValue:int = -1;
      
      private var m_minX:int;
      
      private var m_maxX:int;
      
      private var m_bar:MovieClip;
      
      private var m_tempbar:MovieClip;
      
      private var m_isInit:Boolean = false;
      
      private var m_txtValue:F_label;
      
      private var m_txtExtra:TextField;
      
      private var m_showMax:Boolean;
      
      private var m_obj:MovieClip = new MovieClip();
      
      private var m_extra:int;
      
      private var m_value:int;
      
      public function CommonProgressBar(param1:DisplayObjectContainer, param2:UIComponent, param3:int, param4:int = 1, param5:Boolean = false)
      {
         super(param1,param2,param3);
         m_bar = m_content["fla_mcBlock"];
         m_tempbar = m_content["fla_mcTempBlock"];
         m_txtValue = new F_label(m_content["fla_txtValue"]);
         m_txtExtra = m_content["fla_txtExtra"];
         m_type = param4;
         m_showMax = param5;
      }
      
      public function initProgressBar(param1:int, param2:int) : void
      {
         m_isInit = true;
         m_minX = param1;
         m_maxX = param2;
         reset();
      }
      
      public function startTweenTo(param1:int, param2:int) : void
      {
         if(!m_isInit)
         {
            throw Error("这个组件还没有初始化参数");
         }
         m_maxValue = param2;
         m_value = param1;
         moveBar(m_bar,param1);
         if(m_tempbar)
         {
            moveBar(m_tempbar,param1);
         }
      }
      
      public function startExtraTo(param1:int) : void
      {
         moveBar(m_tempbar,m_value + param1);
      }
      
      private function moveBar(param1:MovieClip, param2:int) : void
      {
         var _loc4_:int = m_minX + param2 / m_maxValue * (m_maxX - m_minX);
         var _loc3_:Number = 3 * (_loc4_ - m_minX) / (m_maxX - m_minX);
         if(param1 == m_bar)
         {
            if(m_showMax)
            {
               TweenUtil.tweenTo(param1,0.1,{
                  "x":_loc4_,
                  "onUpdate":onUpdate
               });
               m_txtValue.text = m_value.toString() + "/" + m_maxValue.toString();
            }
            else
            {
               TweenUtil.tweenTo(param1,_loc3_,{
                  "x":_loc4_,
                  "onUpdate":onUpdate
               });
            }
         }
         else if(param1 == m_tempbar)
         {
            TweenUtil.tweenTo(param1,_loc3_,{
               "x":_loc4_,
               "onComplete":onTweenComplete,
               "onUpdate":onUpdateExtra
            });
         }
      }
      
      public function reset() : void
      {
         m_txtValue.text = "0";
         if(m_txtExtra)
         {
            m_txtExtra.visible = false;
            m_txtExtra.text = "0";
         }
         m_bar.x = m_minX;
         if(m_tempbar)
         {
            m_tempbar.x = m_minX;
         }
      }
      
      private function onUpdateExtra(param1:Number, param2:*) : void
      {
         var _loc3_:int = m_maxValue * ((param2.x - m_minX) / (m_maxX - m_minX));
         _loc3_ -= m_value;
         if(m_txtExtra)
         {
            if(_loc3_ <= 0)
            {
               m_txtExtra.visible = false;
            }
            else
            {
               m_txtExtra.visible = !m_showMax;
               m_txtExtra.text = "(+" + _loc3_.toString() + ")";
            }
         }
      }
      
      private function onUpdate(param1:Number, param2:*) : void
      {
         var _loc3_:int = 0;
         if(!m_showMax)
         {
            _loc3_ = m_maxValue * ((param2.x - m_minX) / (m_maxX - m_minX));
            m_txtValue.text = _loc3_.toString();
         }
      }
      
      private function onUpdate1(param1:Number, param2:*) : void
      {
         var _loc3_:int = int(param2.x);
         m_txtValue.text = _loc3_.toString() + "/" + m_maxValue.toString();
      }
      
      private function onTweenComplete(param1:*) : void
      {
         dispatchEvent(new Event("STOP"));
      }
   }
}

