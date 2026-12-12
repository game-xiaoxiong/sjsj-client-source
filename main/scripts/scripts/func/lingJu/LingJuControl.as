package func.lingJu
{
   import cfg.Global;
   import cookie.CacheData;
   import func.driveYearBeast.DriveYearBeastSend;
   import ui.story.NewStoryModule;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class LingJuControl
   {
      
      private static var m_instance:LingJuControl;
      
      public static var m_curProgress:int;
      
      public static var m_bigReward:int;
      
      public static var m_addTime:int;
      
      public static var m_cheersProgress:int;
      
      public static var m_cheersFinish:int;
      
      public static var m_propList:Array = [18431,18432,18433];
      
      public static var m_arr:Array = [0,0,0];
      
      private var m_panel:LingJuPanel;
      
      private var m_buildPanel:LingJuBuildPanel;
      
      private var g_exchangeArr:Array;
      
      public function LingJuControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : LingJuControl
      {
         if(!m_instance)
         {
            m_instance = new LingJuControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new LingJuPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            showMovie();
         }
         DriveYearBeastSend.requestAllData();
         LingJuSend.requestAllData();
      }
      
      public function showMovie() : void
      {
         var _loc1_:int = int(CacheData.getInstance().seeHellStory);
         if(_loc1_ != 1)
         {
            CacheData.getInstance().seeHellStory = 1;
            NewStoryModule.getInstance().startStory(500090);
         }
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function close() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function checkOpenPanel() : Boolean
      {
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function openBuildPanel() : void
      {
         if(!m_buildPanel)
         {
            m_buildPanel = new LingJuBuildPanel();
         }
         if(!m_buildPanel.isPopUp)
         {
            m_buildPanel.show();
         }
      }
      
      public function receiveAllData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Array) : void
      {
         m_curProgress = param1;
         m_bigReward = param2;
         m_addTime = param3;
         m_cheersProgress = param4;
         m_cheersFinish = param5;
         m_arr = param6;
         update();
      }
      
      public function getTime() : int
      {
         var _loc2_:int = DateManage.getInstance().getTime().getTime() / 1000;
         return int(m_addTime - _loc2_);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBuildPlatform");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getRemainTime(param1:Array) : int
      {
         var _loc2_:Array = null;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc3_:Object in g_exchangeArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = StringUtil.extractStringToArray(_loc3_["Combination"]);
               if(_loc2_[0] == param1[0] && _loc2_[1] == param1[1] && _loc2_[2] == param1[2])
               {
                  return int(_loc3_["Time"]);
               }
            }
         }
         return (param1[0] + param1[1] + param1[2]) * 2;
      }
   }
}

