package func.weekActivity
{
   import cfg.Global;
   import utils.DateManage;
   
   public class WeekActivityControl
   {
      
      private static var m_instance:WeekActivityControl;
      
      public var startTime:int;
      
      public var nowday:int;
      
      public var freeCnt:int;
      
      public var signArr:Array;
      
      public var upWindowMode:int = 0;
      
      private var m_panel:WeekActivityPanel;
      
      public var weekData:Object;
      
      private var endTime:int = 0;
      
      public var freeSignCount:int;
      
      public var signCost:int;
      
      public function WeekActivityControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
      }
      
      public static function getInstance() : WeekActivityControl
      {
         if(!m_instance)
         {
            m_instance = new WeekActivityControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new WeekActivityPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         WeekActivitySend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      private function initCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeekCard");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               endTime = _loc2_["EndTime"];
               weekData = _loc2_;
            }
         }
      }
      
      public function checkOpen() : Boolean
      {
         if(endTime == 0)
         {
            initCFG();
         }
         var _loc1_:int = DateManage.getInstance().getCheckedNowTime().time / 1000;
         if(_loc1_ <= endTime + 864000)
         {
            return true;
         }
         return false;
      }
      
      public function cheakRedDot() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < signArr.length)
         {
            if(signArr[_loc1_] == 1)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
   }
}

