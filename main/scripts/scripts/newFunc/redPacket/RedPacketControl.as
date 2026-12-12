package newFunc.redPacket
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import func.mission.MissionModule;
   import func.specialReward.SpecialRewardControl;
   import newFunc.redPacket.yuanBao.YuanBaoPanel;
   import newFunc.redPacket.yuanBao.YuanBaoTaskPanel;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   
   public class RedPacketControl implements ITween
   {
      
      private static var m_instance:RedPacketControl;
      
      public var todayGet:int;
      
      public var totalGet:int;
      
      public var redPacketList:Array = [];
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var redPacketObject:Object = {};
      
      public var m_deltaTime:int = 0;
      
      private var m_mainPanel:RedPacketMainPanel;
      
      private var m_detailPanel:RedPacketDetailPanel;
      
      private var m_listPanel:RedPacketListPanel;
      
      public var m_rankList:Array = [];
      
      public var m_yuanbaoTaskList:Array;
      
      private var m_yuanBaoPanel:YuanBaoPanel;
      
      private var m_yuanBaoTaskPanel:YuanBaoTaskPanel;
      
      public var m_leftTimeOrign:int;
      
      public var m_leftTime:int;
      
      public var m_state:int;
      
      public var m_leftCount:int;
      
      public var m_allGold:int;
      
      public var m_totalYuanBaoCount:int;
      
      public var m_totalGet:int;
      
      public var m_todayGet:int;
      
      public var m_myChargeTotalGoldCount:int;
      
      private var g_taskArr:Array;
      
      public function RedPacketControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initTaskConfig();
      }
      
      public static function getInstance() : RedPacketControl
      {
         if(!m_instance)
         {
            m_instance = new RedPacketControl();
         }
         return m_instance;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Boolean = true;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(this.m_mainPanel && this.m_mainPanel.isPopUp)
         {
            _loc6_ = DateManage.getInstance().getTime().time / 1000;
            _loc2_ = this.m_leftTime - _loc6_;
            if(_loc2_ >= 0)
            {
               this.m_mainPanel.updatePanel();
            }
            else if(m_leftTimeOrign > 0 && _loc2_ < -1)
            {
               RedPacketSend.requestRedPacketData();
               m_leftTimeOrign = -1;
            }
         }
         var _loc3_:int = int(DateManage.getInstance().getCheckedTime().hoursUTC);
         if(_loc3_ >= 20 && _loc3_ < 22 || _loc3_ >= 12 && _loc3_ < 14)
         {
            TopButtonControl.getInstance().showRedPacketRoundEffect(true);
            _loc5_ = 0;
            if(this.m_state == 2)
            {
               _loc5_ = this.m_leftCount;
            }
            SpecialRewardControl.getInstance().updateCount(47,_loc5_);
         }
         else
         {
            TopButtonControl.getInstance().showRedPacketRoundEffect(false);
            SpecialRewardControl.getInstance().updateCount(47,0);
         }
      }
      
      public function openRedPacketMainPanel() : void
      {
         if(!this.m_mainPanel)
         {
            this.m_mainPanel = new RedPacketMainPanel();
         }
         if(this.m_mainPanel && !this.m_mainPanel.isPopUp)
         {
            this.m_mainPanel.show();
         }
         RedPacketSend.requestRedPacketData();
         RedPacketSend.requestRankData();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function updateMainPanel() : void
      {
         if(this.m_mainPanel && this.m_mainPanel.isPopUp)
         {
            this.m_mainPanel.updatePanel();
         }
      }
      
      public function updateRedPacketRank(param1:Array) : void
      {
         if(this.m_mainPanel && this.m_mainPanel.isPopUp)
         {
            this.m_mainPanel.refreshRedPacketRank(param1);
         }
      }
      
      public function openRedPacketDetailPanel() : void
      {
         if(!this.m_detailPanel)
         {
            this.m_detailPanel = new RedPacketDetailPanel();
         }
         if(this.m_detailPanel && !this.m_detailPanel.isPopUp)
         {
            this.m_detailPanel.show();
         }
      }
      
      public function openRedPacketListPanel(param1:int = 1) : void
      {
         if(!this.m_listPanel)
         {
            this.m_listPanel = new RedPacketListPanel();
         }
         this.m_listPanel.openIndex = param1;
         if(this.m_listPanel && !this.m_listPanel.isPopUp)
         {
            this.m_listPanel.show();
         }
      }
      
      public function updateRedPacketGetList() : void
      {
         if(this.m_listPanel && this.m_listPanel.isPopUp)
         {
            this.m_listPanel.refreshGetListData();
         }
      }
      
      public function updateSendList(param1:Array) : void
      {
         if(this.m_listPanel && this.m_listPanel.isPopUp)
         {
            this.m_listPanel.refreshSendListData(param1);
         }
      }
      
      public function openYuanBaoPanel(param1:int, param2:int) : void
      {
         if(!m_yuanBaoPanel)
         {
            m_yuanBaoPanel = new YuanBaoPanel();
         }
         m_yuanBaoPanel.setData(param1,param2);
         if(m_yuanBaoPanel && !m_yuanBaoPanel.isPopUp)
         {
            m_yuanBaoPanel.show();
         }
      }
      
      public function openYuanBaoTaskPanel() : void
      {
         if(!m_yuanBaoTaskPanel)
         {
            m_yuanBaoTaskPanel = new YuanBaoTaskPanel();
         }
         if(m_yuanBaoTaskPanel && !m_yuanBaoTaskPanel.isPopUp)
         {
            m_yuanBaoTaskPanel.show();
         }
         RedPacketSend.requestRedPacketData();
      }
      
      public function updateYuanBaoTaskPanel() : void
      {
         if(m_yuanBaoTaskPanel)
         {
            m_yuanBaoTaskPanel.update();
         }
      }
      
      public function closeYuanBaoTaskPanel() : void
      {
         if(m_yuanBaoTaskPanel)
         {
            m_yuanBaoTaskPanel.hide();
            this.m_mainPanel.hide();
         }
      }
      
      private function initTaskConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChargeRedPacket");
         g_taskArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_taskArr.push(_loc2_);
            }
         }
      }
      
      public function getTaskDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_taskArr)
         {
            initTaskConfig();
         }
         for each(var _loc2_:Object in g_taskArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

