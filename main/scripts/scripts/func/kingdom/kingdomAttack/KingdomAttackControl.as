package func.kingdom.kingdomAttack
{
   import cfg.Global;
   import cookie.CacheData;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.protocal.KingdomAttackSend;
   import ui.prompt.PromptControl;
   
   public class KingdomAttackControl
   {
      
      public static const PASS_ID:int = 117501;
      
      private static var g_instance:KingdomAttackControl;
      
      private var m_panel:KingdomAttackPanel;
      
      private var m_evaluatePanel:KingdomAttackEvaluate;
      
      private var m_reportPanel:KingdomAttackReportPanel;
      
      private var m_curWallData:WallBuildingData;
      
      private var m_animaitonDic:Dictionary;
      
      private var m_curPid:int;
      
      public function KingdomAttackControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_panel = new KingdomAttackPanel();
         m_evaluatePanel = new KingdomAttackEvaluate();
         m_reportPanel = new KingdomAttackReportPanel();
      }
      
      public static function getInstance() : KingdomAttackControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomAttackControl();
         return g_instance;
      }
      
      public function get curPid() : int
      {
         return m_curPid;
      }
      
      public function set curPid(param1:int) : void
      {
         m_curPid = param1;
      }
      
      public function get curWallData() : WallBuildingData
      {
         return m_curWallData;
      }
      
      public function set curWallData(param1:WallBuildingData) : void
      {
         m_curWallData = param1;
      }
      
      public function getReportStatus(param1:KingdomAttackReportData) : int
      {
         if(param1.result == 0)
         {
            if(param1.rewarded == 0)
            {
               return 1;
            }
            return 2;
         }
         if(param1.isRevenge == 1)
         {
            return 5;
         }
         if(param1.revenged == 0)
         {
            return 3;
         }
         return 4;
      }
      
      public function getAttackFood() : int
      {
         var _loc1_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         return int(_loc1_.level * 20);
      }
      
      public function checkCanAttack() : int
      {
         var _loc2_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc3_:int = _loc2_.level * 20;
         var _loc1_:int = KingdomDataControl.getInstance().getRealResNumByType(34);
         if(_loc1_ < _loc3_)
         {
            return 1;
         }
         if(_loc2_.duration < 40)
         {
            return 2;
         }
         if(GameData.me.country == 0)
         {
            return 3;
         }
         return 0;
      }
      
      public function openMainPanel() : void
      {
         var _loc1_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(_loc1_);
         if(_loc2_.ball.stagePayOver || Boolean(_loc2_.ball.veteranOver))
         {
            PromptControl.getInstance().autoDestroyText("出战武魂已过期");
            return;
         }
         switch(checkCanAttack())
         {
            case 0:
               KingdomModule.getInstance().closePanel();
               PromptControl.getInstance().autoDestroyText("扣除肉块" + KingdomAttackControl.getInstance().getAttackFood());
               m_panel.show();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("征战所需肉块不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("城墙耐久度小于40%");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请先点击主城选择国家");
         }
      }
      
      public function update() : void
      {
         m_panel.receiveSearch();
      }
      
      public function _PT_StartSearch() : void
      {
         KingdomAttackSend.request_unify_expedition_start_match();
      }
      
      public function _ST_StartSearch(param1:WallBuildingData) : void
      {
         m_curWallData = param1;
         m_panel.receiveSearch();
      }
      
      public function _PT_CancelSearch() : void
      {
      }
      
      public function _PT_Chanllege() : void
      {
      }
      
      public function _ST_Chanllege() : void
      {
      }
      
      public function _ST_Evaluate() : void
      {
      }
      
      public function getAnimation(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = null;
         if(m_animaitonDic == null)
         {
            m_animaitonDic = new Dictionary();
         }
         if(m_animaitonDic[param1])
         {
            return m_animaitonDic[param1] as MovieClip;
         }
         _loc2_ = Global.g_ResourcesManager.getResForDisObj("KingdomAttack_Animation_" + param1) as MovieClip;
         m_animaitonDic[param1] = _loc2_;
         switch(param1)
         {
            case "Search":
               _loc2_.x = 433;
               _loc2_.y = 175;
               break;
            case "VS":
               _loc2_.x = 525;
               _loc2_.y = 272;
               break;
            case "Win":
               _loc2_.x = 685;
               _loc2_.y = 32;
               _loc2_.rotation = 30;
         }
         return _loc2_;
      }
      
      public function showEvaluate(param1:Function) : void
      {
         m_evaluatePanel.closeCallback = param1;
         m_evaluatePanel.show();
      }
      
      public function openReportPanel() : void
      {
         KingdomAttackControl.getInstance().saveReportCache();
         m_reportPanel.show();
      }
      
      public function updateReportPanel() : void
      {
         m_reportPanel.readyToUpdateWhenMainData();
      }
      
      public function checkShowReport() : Boolean
      {
         var _loc1_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc2_:KingdomAttackReportData = _loc1_.reportArr[0];
         if(_loc2_ && CacheData.getInstance().kingdomAttackTime == _loc2_.time || _loc2_ == null)
         {
            return false;
         }
         return true;
      }
      
      public function saveReportCache() : void
      {
         var _loc1_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc2_:KingdomAttackReportData = _loc1_.reportArr[0];
         if(_loc2_)
         {
            CacheData.getInstance().kingdomAttackTime = _loc2_.time;
            KingdomModule.getInstance().update(6);
         }
      }
   }
}

