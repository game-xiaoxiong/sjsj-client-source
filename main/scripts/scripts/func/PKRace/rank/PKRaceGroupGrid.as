package func.PKRace.rank
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class PKRaceGroupGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcResult:MovieClip;
      
      private var m_txtPlayerName:F_label;
      
      private var m_txtStart:F_label;
      
      private var m_txtLeft:F_label;
      
      private var m_mcBg:MovieClip;
      
      private var m_data:Array;
      
      private var m_timer:Timer;
      
      private var m_time:int;
      
      private var m_txtEnd:F_label;
      
      public function PKRaceGroupGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcResult = m_content["fla_mcResult"] as MovieClip;
         m_txtPlayerName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtEnd = new F_label(m_content["fla_txtEnd"] as TextField);
         m_txtEnd.visible = false;
         m_txtPlayerName.textField.mouseEnabled = true;
         m_txtPlayerName.textField.selectable = false;
         m_txtPlayerName.textField.addEventListener("click",onShowOption);
         m_txtStart = new F_label(m_content["fla_startTime"] as TextField);
         m_txtLeft = new F_label(m_content["fla_leftTime"] as TextField);
         m_mcBg = m_content["fla_mcBg"] as MovieClip;
         reset();
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data[0];
            _loc2_.name = m_data[1];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      private function reset() : void
      {
         m_mcResult.visible = m_data != null;
         m_txtPlayerName.visible = m_data != null;
         m_txtLeft.visible = m_data != null;
         m_txtStart.visible = m_data != null;
         m_mcBg.gotoAndStop(2);
         m_mcResult.visible = false;
         m_mcResult.gotoAndStop(1);
         m_txtEnd.visible = false;
         removeTimer();
      }
      
      public function setData(param1:Array) : void
      {
         m_data = param1;
         reset();
         if(param1)
         {
            m_txtStart.text = "开始时间";
            m_txtLeft.text = getTimeStr(param1[3]);
            if(param1[2] > 0)
            {
               m_mcResult.gotoAndStop(param1[2]);
               m_mcResult.visible = true;
               removeTimer();
            }
            else
            {
               createTimer();
            }
            m_txtPlayerName.htmlText = getPlayerLink(param1[1]);
            timerHandler(null);
            m_txtLeft.visible = param1[2] == 0;
            m_txtStart.visible = param1[2] == 0;
            m_txtEnd.visible = param1[2] > 0;
         }
      }
      
      private function createTimer() : void
      {
         m_timer = new Timer(1000);
         m_timer.addEventListener("timer",timerHandler);
         m_timer.start();
      }
      
      private function removeTimer() : void
      {
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timer",timerHandler);
            m_timer = null;
         }
      }
      
      private function timerHandler(param1:TimerEvent) : void
      {
         m_time = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = 2;
         if(m_time >= m_data[3] && m_time < m_data[4])
         {
            if(m_data[2] == 0)
            {
               _loc2_ = 1;
            }
         }
         m_mcBg.gotoAndStop(_loc2_);
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      private function updateStatus() : void
      {
      }
      
      private function getTimeStr(param1:int) : String
      {
         var _loc2_:Date = new Date(param1 * 1000);
         var _loc5_:String = "";
         var _loc3_:String = _loc2_.getMinutes().toString();
         if(_loc2_.getMinutes() == 0)
         {
            _loc3_ = "00";
         }
         var _loc4_:String = _loc2_.getSeconds().toString();
         if(_loc2_.getSeconds() == 0)
         {
            _loc4_ = "00";
         }
         return _loc2_.getHours() + ":" + _loc3_ + ":" + _loc4_;
      }
   }
}

