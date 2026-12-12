package func.zhenZhangLiao
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import event.GameEvent;
   import func.ThirteenHours.ThirteenHoursDiscount;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.zhenZhangLiao.bowForge.BowForgePanel;
   import net.protocol.fishGame.FishGameSend;
   import utils.DateManage;
   import utils.HashMap;
   
   public class ZhenZhangLiaoControl implements ITween
   {
      
      private static var m_instance:ZhenZhangLiaoControl;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:ZhenZhangLiaoPanel;
      
      public var m_sencondRedPoint:int;
      
      private var m_discountPanel:ThirteenHoursDiscount;
      
      private var m_commitPanel:ZhenZhangLiaoCommit;
      
      private var m_taskPanel:ZhenZhangLiaoTaskPanel;
      
      public var m_duanZaoCount:int;
      
      public var m_duanzaoEndTime:int;
      
      private var m_bowForgePanel:BowForgePanel;
      
      public var m_deltaTime:int = 0;
      
      public var m_progress:int;
      
      public var m_progress2:int;
      
      public var m_rewardState1:int;
      
      public var m_rewardState2:int;
      
      public var m_materialArr:Array;
      
      public var m_exchangeArr:Array;
      
      public var m_proRewardArr:Array;
      
      public var m_signReward:int;
      
      public var m_totalSignCount:int;
      
      public var m_canSignToday:int;
      
      private var g_rewardArr:Array;
      
      private var SkillRecommendCached:HashMap = new HashMap();
      
      public function ZhenZhangLiaoControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         Global.g_LocalEvents.addEventListener("NEW_CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : ZhenZhangLiaoControl
      {
         if(!m_instance)
         {
            m_instance = new ZhenZhangLiaoControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new ZhenZhangLiaoPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         ZhenZhangLiaoSend.requestAllData();
         FishGameSend.requestFishGameData();
      }
      
      public function openPanelByPage(param1:int) : void
      {
         if(!m_panel)
         {
            m_panel = new ZhenZhangLiaoPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.openPage(param1);
         ZhenZhangLiaoSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         var _loc1_:int = 0;
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = this.m_duanzaoEndTime - _loc3_;
         if(_loc2_ <= 0)
         {
            _loc1_ = 3 - this.m_duanZaoCount;
         }
         else
         {
            _loc1_ = 0;
         }
      }
      
      public function onClose(param1:GameEvent) : void
      {
         this.m_panel.hide();
         this.closeTaskPanel();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openDiscountPanel() : void
      {
         if(!m_discountPanel)
         {
            m_discountPanel = new ThirteenHoursDiscount();
            m_discountPanel.setResource("ZhenZhangLiao","SJ_ZhenZhangLiao_Discount","COLLECT_ZHANGLIAO");
         }
         if(!m_discountPanel.isPopUp)
         {
            m_discountPanel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
      }
      
      public function updateDiscountPanel() : void
      {
         if(m_discountPanel)
         {
            m_discountPanel.update();
         }
      }
      
      public function openCommitPanel() : void
      {
         if(!m_commitPanel)
         {
            m_commitPanel = new ZhenZhangLiaoCommit();
            m_commitPanel.setResource("ZhenZhangLiao","SJ_ZhenZhangLiaoCommit_Mc","COLLECT_ZHANGLIAO");
         }
         if(!m_commitPanel.isPopUp)
         {
            m_commitPanel.show();
         }
         m_commitPanel.setData(m_materialArr);
      }
      
      public function updateCommitPanel() : void
      {
         if(m_commitPanel)
         {
            m_commitPanel.setData(m_materialArr);
         }
      }
      
      public function openTaskPanel() : void
      {
         if(!m_taskPanel)
         {
            m_taskPanel = new ZhenZhangLiaoTaskPanel();
         }
         if(!m_taskPanel.isPopUp)
         {
            m_taskPanel.show();
         }
      }
      
      public function updateTaskPanel() : void
      {
         if(m_taskPanel)
         {
            m_taskPanel.update();
         }
      }
      
      public function closeTaskPanel() : void
      {
         if(m_taskPanel)
         {
            m_taskPanel.hide();
         }
      }
      
      public function openBowForgePanel() : void
      {
         if(!m_bowForgePanel)
         {
            m_bowForgePanel = new BowForgePanel();
         }
         if(!m_bowForgePanel.isPopUp)
         {
            m_bowForgePanel.show();
         }
         ZhenZhangLiaoSend.requestAllData();
      }
      
      public function updateBowForgePanel() : void
      {
         if(m_bowForgePanel)
         {
            m_bowForgePanel.update();
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               if(m_bowForgePanel && m_bowForgePanel.isPopUp)
               {
                  m_bowForgePanel.update();
               }
            }
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propCollectZhangliao");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_rewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchangeId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function setSkillRecommendCached(param1:String, param2:Array) : void
      {
         SkillRecommendCached.put(param1,param2);
      }
      
      public function getSkillRecommendCached(param1:String) : Array
      {
         return SkillRecommendCached.getValue(param1);
      }
      
      public function getPercentStr(param1:Number, param2:Number) : String
      {
         if(param2 <= 0)
         {
            return "0%";
         }
         var _loc3_:Number = int(param1 / param2 * 1000) / 10;
         if(_loc3_ == int(_loc3_))
         {
            return int(_loc3_) + "%";
         }
         return _loc3_.toFixed(1) + "%";
      }
   }
}

