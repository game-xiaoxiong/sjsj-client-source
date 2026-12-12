package func.buttonLog
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.ButtonLogData;
   import event.LocalEvent;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import net.protocol.game.Send;
   
   public class ButtonLogModule extends EventDispatcher implements ITween
   {
      
      private static var g_instance:ButtonLogModule;
      
      private const SEND_TIME:int = 900000;
      
      private var m_time:int;
      
      private var m_buttonRecord:Dictionary;
      
      private var m_panelRecord:Dictionary;
      
      private var m_data:ButtonLogData;
      
      public function ButtonLogModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
         initListener();
      }
      
      public static function getInstance() : ButtonLogModule
      {
         if(g_instance == null)
         {
            g_instance = new ButtonLogModule();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc2_:Object = null;
         TweenControl.getInstance().addTween(this);
         m_buttonRecord = new Dictionary();
         m_panelRecord = new Dictionary();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propButtonLog");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               parseToData(_loc2_);
            }
         }
      }
      
      private function parseToData(param1:Object) : void
      {
         m_data = new ButtonLogData();
         m_data.id = int(param1["ButtonID"]);
         m_data.type = int(param1["ButtonType"]);
         m_data.desc = String(param1["Desc"]);
         m_data.numCount = 0;
         if(m_data.type == 6)
         {
            m_panelRecord[m_data.id] = m_data;
         }
         else
         {
            m_buttonRecord[m_data.id] = m_data;
         }
      }
      
      private function initListener() : void
      {
         Global.g_LocalEvents.addEventListener("SYS_MARK_BUTTON_CLICK",onMarkButtonClick);
         Global.g_LocalEvents.addEventListener("SYS_MARK_PANEL_OPEN",onMarkPanelOpen);
         Global.g_LocalEvents.addEventListener("SYS_MARK_PANEL_CLOSE",onMarkPanelClose);
      }
      
      private function onMarkButtonClick(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         m_data = m_buttonRecord[_loc2_[0]];
         if(m_data)
         {
            m_data.numCount++;
         }
      }
      
      private function onMarkPanelOpen(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         m_data = m_panelRecord[_loc2_[0]];
         if(m_data)
         {
            m_data.startCount = true;
         }
      }
      
      private function onMarkPanelClose(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         m_data = m_panelRecord[_loc2_[0]];
         if(m_data)
         {
            m_data.startCount = false;
            m_data.numCount /= 1000;
            Send.sendButtonLog([m_data]);
            m_data.numCount = 0;
         }
      }
      
      public function sendRecord() : void
      {
         var _loc1_:Array = [];
         for each(m_data in m_buttonRecord)
         {
            if(m_data.numCount > 0)
            {
               _loc1_.push(m_data);
               if(_loc1_.length > 40)
               {
                  Send.sendButtonLog(_loc1_);
                  _loc1_ = [];
               }
            }
         }
         if(_loc1_.length > 0)
         {
            Send.sendButtonLog(_loc1_);
         }
         clearData();
      }
      
      private function clearData() : void
      {
         m_time = 0;
         for each(m_data in m_buttonRecord)
         {
            m_data.numCount = 0;
         }
      }
      
      public function refresh(param1:int) : void
      {
         for each(m_data in m_panelRecord)
         {
            if(m_data.startCount)
            {
               m_data.numCount += param1;
            }
         }
         m_time += param1;
         if(m_time > 900000)
         {
            sendRecord();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

