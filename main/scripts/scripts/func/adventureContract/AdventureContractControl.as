package func.adventureContract
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import utils.DateManage;
   
   public class AdventureContractControl
   {
      
      private static var m_instance:AdventureContractControl;
      
      private var m_panel:AdventureContractPanel;
      
      public var selectIndex:int;
      
      public var layerState:int = 2;
      
      public var m_score:int;
      
      public var m_taskList:Array;
      
      public var m_rewardList:Array;
      
      public var g_taskArr:Array;
      
      public var g_rewardArr:Array;
      
      public function AdventureContractControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initRewardConfig();
      }
      
      public static function getInstance() : AdventureContractControl
      {
         if(!m_instance)
         {
            m_instance = new AdventureContractControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new AdventureContractPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         AdventureContractSend.requestAllData();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function setPointIndex(param1:int) : void
      {
         selectIndex = param1;
         this.update();
      }
      
      public function updateRedPoint() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = this.getMaxProgress();
         _loc1_ = _loc2_ - int(this.m_rewardList.length);
         SpecialRewardControl.getInstance().updateCount(124,_loc1_);
      }
      
      public function changeLayerImage(param1:Boolean) : void
      {
         layerState = 1;
         if(param1)
         {
            layerState = 2;
         }
         this.update();
      }
      
      private function initConfig() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMaoxianqiyueTask");
         g_taskArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               g_taskArr[_loc3_ - 1] = _loc2_;
            }
         }
      }
      
      private function initRewardConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMaoxianqiyue");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getMaxProgress() : int
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < g_rewardArr.length)
         {
            _loc3_ = g_rewardArr[_loc4_];
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = int(_loc3_["Value"]);
               _loc5_ = int(_loc3_["Id"]);
               if(this.m_score >= _loc1_)
               {
                  _loc2_ = _loc5_;
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getDaystr() : String
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         var _loc9_:Date = new Date(_loc1_.time + 28800000);
         var _loc10_:int = _loc9_.dayUTC;
         _loc10_ = int(_loc10_ == 0 ? 7 : _loc10_);
         var _loc6_:int = 5 - _loc10_;
         if(_loc6_ > 0)
         {
            _loc6_ -= 7;
         }
         var _loc5_:Number = _loc9_.hoursUTC;
         var _loc4_:Number = _loc9_.minutesUTC;
         var _loc2_:Number = _loc9_.secondsUTC;
         var _loc7_:Date = new Date(_loc9_.time - (_loc5_ * 60 * 60 + _loc4_ * 60 + _loc2_) + _loc6_ * 24 * 3600 * 1000);
         var _loc8_:Date = new Date(_loc7_.time + 518400000);
         return (_loc7_.monthUTC + 1).toString() + "月" + _loc7_.dateUTC.toString() + "日" + " - " + (_loc8_.monthUTC + 1).toString() + "月" + _loc8_.dateUTC.toString() + "日";
      }
   }
}

