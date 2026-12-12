package func.WuShuangTrainPanel
{
   import cfg.Global;
   
   public class WuShuangTrainControl
   {
      
      private static var m_instance:WuShuangTrainControl;
      
      private static var QUALITY:Array = ["凡","初","良","优","上","极"];
      
      private var m_curSoulId:int;
      
      private var m_panel:WuShuangTrainPanel;
      
      public var m_passList:Array = [];
      
      private var g_passArr:Array;
      
      public function WuShuangTrainControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : WuShuangTrainControl
      {
         if(!m_instance)
         {
            m_instance = new WuShuangTrainControl();
         }
         return m_instance;
      }
      
      public function openPanel(param1:int) : void
      {
         if(!m_panel)
         {
            m_panel = new WuShuangTrainPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_curSoulId = param1;
         WuShuangTrainSend.requestAllData(param1);
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.setData(m_curSoulId);
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPeerlessAdventure");
         g_passArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_passArr.push(_loc2_);
            }
         }
      }
      
      public function getPassDataBySoulId(param1:int, param2:int) : Object
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!g_passArr)
         {
            initConfig();
         }
         for each(var _loc5_:Object in g_passArr)
         {
            if(_loc5_ && !(_loc5_ is String))
            {
               _loc3_ = int(_loc5_["SoulId"]);
               _loc4_ = int(_loc5_["Index"]);
               if(param1 == _loc3_ && param2 == _loc4_)
               {
                  return _loc5_;
               }
            }
         }
         return null;
      }
      
      public function TaskDesc(param1:int, param2:int, param3:int) : String
      {
         var _loc4_:String = "";
         switch(param1 - 1)
         {
            case 0:
               _loc4_ = "武魂等级到达" + param2 + "级";
               break;
            case 1:
               _loc4_ = "战力到达" + param2;
               break;
            case 2:
               _loc4_ = "魂解等级到达" + param2 + "级";
               break;
            case 3:
               _loc4_ = "器灵等级到达" + param2 + "级";
               break;
            case 4:
               _loc4_ = "心法任意" + param2 + "孔到达" + param3 + "级";
               break;
            case 5:
               _loc4_ = "魂解品质上升到" + QUALITY[param2 - 1] + "品";
         }
         return _loc4_;
      }
   }
}

