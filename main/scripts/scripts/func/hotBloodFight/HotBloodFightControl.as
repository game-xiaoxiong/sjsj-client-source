package func.hotBloodFight
{
   import animation.ITween;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import func.theRevenant.TheRevenantSend;
   import utils.DateManage;
   
   public class HotBloodFightControl implements ITween
   {
      
      private static var m_instance:HotBloodFightControl;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:HotBloodFightPanel;
      
      private var m_deltaTime:int = 0;
      
      public var m_curPage:int = 1;
      
      public var m_fightCount:int;
      
      public var m_maxHurts:int;
      
      public var m_hp:String;
      
      public var m_nextRefreshTime:int;
      
      public var m_rankList:Array = [];
      
      private var m_rankPanel:HotBloodFightRank;
      
      private var m_alertPanel:HotBloodFightAlert;
      
      public function HotBloodFightControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : HotBloodFightControl
      {
         if(!m_instance)
         {
            m_instance = new HotBloodFightControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new HotBloodFightPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         HotBloodFightSend.requestHotBloodRankData();
         HotBloodFightSend.requestHotBloodData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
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
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               _loc3_ = DateManage.getInstance().getTime().time / 1000;
               _loc2_ = this.m_nextRefreshTime - _loc3_;
               if(_loc2_ > 0)
               {
                  if(this.m_panel && this.m_panel.isPopUp)
                  {
                     this.m_panel.refreshTime();
                  }
               }
               m_deltaTime = 0;
            }
         }
      }
      
      public function openRankPanel() : void
      {
         if(!m_rankPanel)
         {
            m_rankPanel = new HotBloodFightRank();
         }
         if(!m_rankPanel.isPopUp)
         {
            m_rankPanel.show();
         }
         TheRevenantSend.requestRankData();
      }
      
      public function updateRankPanel() : void
      {
         if(m_rankPanel)
         {
            m_rankPanel.update();
         }
      }
      
      public function openAlertPanel(param1:int, param2:int) : void
      {
         if(!m_alertPanel)
         {
            m_alertPanel = new HotBloodFightAlert();
         }
         m_alertPanel.setData(param1,param2);
         if(!m_alertPanel.isPopUp)
         {
            m_alertPanel.show();
         }
      }
      
      public function isLockTigerPass() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:String = _loc2_.fullYear + "/" + (_loc2_.monthUTC + 1) + "/" + _loc2_.date;
         var _loc3_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 1:00:00");
         var _loc5_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 7:00:00"));
         var _loc4_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 13:00:01");
         var _loc6_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 18:00:00"));
         if((_loc3_ || _loc5_) && (_loc4_ || _loc6_))
         {
            return true;
         }
         return false;
      }
      
      public function isLockDragonPass() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:String = _loc2_.fullYear + "/" + (_loc2_.monthUTC + 1) + "/" + _loc2_.date;
         var _loc3_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 7:00:01");
         var _loc5_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 13:00:00"));
         var _loc4_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 18:00:01");
         var _loc6_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 23:00:00"));
         if((_loc3_ || _loc5_) && (_loc4_ || _loc6_))
         {
            return true;
         }
         return false;
      }
      
      public function isRefreshingMonster() : Boolean
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = this.m_nextRefreshTime - _loc2_;
         if(_loc1_ > 0)
         {
            return true;
         }
         return false;
      }
   }
}

