package func.barracks.godCamp.teamRank
{
   import cfg.Global;
   import ui.adventure.AdventureMapContorl;
   import ui.movetostop.MoveToStopControll;
   import utils.HashMap;
   
   public class CampRankControl
   {
      
      private static var m_instance:CampRankControl;
      
      private var passDic:HashMap;
      
      private var passRankRewardDic:HashMap;
      
      public var passId:int;
      
      public var passStatus:int;
      
      public var challengeCount:int;
      
      public var campValue:int;
      
      public var myValue:int;
      
      public var rankList:Array;
      
      public var starList:Array;
      
      private var m_panel:CampRankPanel;
      
      public function CampRankControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : CampRankControl
      {
         if(!m_instance)
         {
            m_instance = new CampRankControl();
         }
         return m_instance;
      }
      
      private function initCampPassCfg() : void
      {
         var _loc2_:Object = null;
         this.passDic = new HashMap();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propCampAuctionPass");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               passDic.put(int(_loc2_["Id"]),_loc2_);
            }
         }
      }
      
      private function initPassRankRewardCfg() : void
      {
         var _loc2_:Object = null;
         this.passRankRewardDic = new HashMap();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAuctionPassRank");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               passRankRewardDic.put(int(_loc2_["Id"]),_loc2_);
            }
         }
      }
      
      public function getPassCfg(param1:int) : Object
      {
         if(!this.passDic)
         {
            this.initCampPassCfg();
         }
         return this.passDic.getValue(param1);
      }
      
      public function getPassRankRewardCfg(param1:int) : Object
      {
         if(!this.passRankRewardDic)
         {
            this.initPassRankRewardCfg();
         }
         return this.passRankRewardDic.getValue(param1);
      }
      
      public function passRewardCfgList(param1:int) : Array
      {
         var _loc4_:Object = null;
         var _loc2_:Array = [];
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propAuctionPass");
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               if(int(_loc4_["PassId"]) == param1)
               {
                  _loc2_.push(_loc4_);
               }
            }
         }
         return _loc2_;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new CampRankPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function updatePassRank() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refreshCampRankPanel();
         }
      }
      
      public function updatePassStar() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refreshWeekStarPanel();
         }
      }
      
      public function updatePassScore() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function goPass(param1:Object) : void
      {
         var _loc2_:int = int(param1["Id"]);
         switch(_loc2_ - 1)
         {
            case 0:
            case 2:
               AdventureMapContorl.getInstance().openToPass(int(param1["PassId"]));
               break;
            case 1:
               MoveToStopControll.instance.onOpenMoveToStopPanle();
         }
      }
   }
}

