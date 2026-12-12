package func.nation.invest
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import func.mission.MissionModule;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.newTask.Send;
   import ui.activity.PromptMsgCanCallBack;
   import utils.DateManage;
   
   public class NationInvestControl
   {
      
      public static const REFRESH_DATA:int = 0;
      
      public static const INVEST_ONCE:int = 1;
      
      public static const INVEST_MONTHLY:int = 2;
      
      private static var g_instance:NationInvestControl;
      
      private var m_panel:NationInvestPanel;
      
      public function NationInvestControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : NationInvestControl
      {
         if(!g_instance)
         {
            g_instance = new NationInvestControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_panel = new NationInvestPanel();
      }
      
      public function openPanel(param1:MovieClip = null) : void
      {
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         else
         {
            m_panel.refresh();
         }
      }
      
      public function autoChooseToOpen() : void
      {
         if(MissionModule.getInstance().checkOpenPanelMission(1001))
         {
            Send.sendPanelMissionCompleted(1001);
         }
         if(NationInvestDataControl.getInstance().allGet())
         {
            this.switchTab(2);
         }
         else
         {
            this.switchTab(1);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         m_panel.type = param1;
         this.openPanel();
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:* = 0;
         if(!NationInvestDataControl.getInstance().has_invested)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc4_ = int(GameData.me.maxSoulLevel);
            _loc6_ = 1;
            while(_loc6_ <= 10)
            {
               _loc8_ = int(NationInvestDataControl.getInstance().reward_info[_loc6_]);
               _loc5_ = _loc6_ * 10;
               if(_loc8_ != 1 && _loc4_ >= _loc5_)
               {
                  _loc2_++;
               }
               _loc6_++;
            }
         }
         var _loc3_:Date = DateManage.getInstance().getCheckedTime();
         if(_loc3_.dayUTC != 0 && _loc3_.dayUTC != 6)
         {
            _loc7_ = _loc2_;
         }
         else if(NationInvestDataControl.getInstance().total_output > 0)
         {
            _loc7_ = int(_loc2_ + 1);
         }
         else
         {
            _loc7_ = _loc2_;
         }
         SpecialRewardControl.getInstance().updateCount(6,_loc7_);
         if(m_panel.isPopUp)
         {
            m_panel.type = 0;
            m_panel.refresh();
         }
      }
      
      public function openOrClosePanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
         else
         {
            this.switchTab(1);
         }
      }
      
      public function onShowGetReturn() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "投资成功！\n快去升级拿元宝吧";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1,onCallBack);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function updatePanelAfter() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.refreshAfter();
         }
      }
      
      private function onCallBack() : void
      {
         openPanel();
      }
      
      public function closePanel() : void
      {
         m_panel.hide();
      }
   }
}

