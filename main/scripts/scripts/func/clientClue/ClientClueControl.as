package func.clientClue
{
   import flash.utils.Dictionary;
   import func.clientClue.protocal.ClientClueSend;
   import func.weddingSnow.ui.snowIsland.WeddingClueSuccessPanel;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   
   public class ClientClueControl
   {
      
      private static var g_instance:ClientClueControl;
      
      public static const WEDDING_CLUE:int = 1;
      
      private var m_gameData:FindSisterData;
      
      private var m_funcData:ClientClueData;
      
      private var m_panel:FindSisterPanel;
      
      private var m_needUpdateDic:Dictionary = new Dictionary();
      
      private var m_subUIDic:Dictionary = new Dictionary();
      
      private var m_curRewardClue:int;
      
      private var m_resultPanel:WeddingClueSuccessPanel;
      
      public function ClientClueControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_funcData = new ClientClueData();
         m_panel = new FindSisterPanel();
         m_gameData = new FindSisterData();
         m_resultPanel = new WeddingClueSuccessPanel();
      }
      
      public static function getInstance() : ClientClueControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new ClientClueControl();
         return g_instance;
      }
      
      public function get curRewardClue() : int
      {
         return m_curRewardClue;
      }
      
      public function set curRewardClue(param1:int) : void
      {
         m_curRewardClue = param1;
      }
      
      public function get panel() : FindSisterPanel
      {
         return m_panel;
      }
      
      public function get gameData() : FindSisterData
      {
         return m_gameData;
      }
      
      public function get funcData() : ClientClueData
      {
         return m_funcData;
      }
      
      public function startClue() : void
      {
         ClientClueSend.request_clue_find();
      }
      
      public function finishStep(param1:int, param2:int) : void
      {
         var _loc3_:ClientClueConfigDataItem = ClientClueConfigData.getInstance().getItem(param1);
         ClientClueSend.request_clue_next_step(param1,param2 + 1);
      }
      
      public function openFindSisterPanel(param1:int) : void
      {
         m_panel.findSisterId = param1;
         m_panel.show();
      }
      
      public function getFindSisterConfigItem(param1:int) : FindSisterConfigDataItem
      {
         var _loc2_:ClientClueConfigDataItem = ClientClueConfigData.getInstance().getItem(param1);
         var _loc3_:int = _loc2_.getFindConfig(m_funcData.getClueStatus(param1));
         return FindSisterConfigData.getInstance().getItem(_loc3_);
      }
      
      public function pushOuterSubUI(param1:int, param2:CommonSubUI) : void
      {
         m_subUIDic[param1] = param2;
         if(m_needUpdateDic[param1] == true)
         {
            param2.readyToUpdate();
            m_needUpdateDic[param1] = false;
         }
      }
      
      public function updateOuterSubUI(param1:int) : void
      {
         if(m_subUIDic[param1])
         {
            (m_subUIDic[param1] as CommonSubUI).readyToUpdate();
         }
         else
         {
            m_needUpdateDic[param1] = true;
         }
      }
      
      public function checkFindAll() : Boolean
      {
         var _loc4_:Object = m_funcData.showClueStatus[m_funcData.curIndex];
         var _loc3_:int = int(_loc4_["step"]);
         var _loc5_:int = int(_loc4_["id"]);
         var _loc1_:ClientClueConfigDataItem = ClientClueConfigData.getInstance().getItem(_loc5_);
         var _loc2_:int = _loc1_.getFindConfig(_loc3_);
         var _loc6_:FindSisterConfigDataItem = FindSisterConfigData.getInstance().getItem(_loc2_);
         if(m_gameData.findCnt >= _loc6_.specialNum)
         {
            return true;
         }
         return false;
      }
      
      public function checkResult() : void
      {
         var _loc2_:Object = m_funcData.showClueStatus[m_funcData.curIndex];
         var _loc1_:int = int(_loc2_["step"]);
         var _loc3_:int = int(_loc2_["id"]);
         if(checkFindAll())
         {
            PromptControl.getInstance().autoDestroyText("全部找出，要好好保护视力哦");
            finishStep(_loc3_,_loc1_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("非常可惜");
         }
         gameData.findCnt = 0;
         m_panel.stopTime();
      }
      
      public function checkIsWaed() : Boolean
      {
         return m_gameData.isWaed;
      }
      
      public function checkWaResult() : void
      {
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         if(checkIsWaed())
         {
            PromptControl.getInstance().autoDestroyText("恭喜挖到宝");
            _loc2_ = m_funcData.showClueStatus[m_funcData.curIndex];
            _loc1_ = int(_loc2_["step"]);
            _loc3_ = int(_loc2_["id"]);
            finishStep(_loc3_,_loc1_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("没找到，大侠请重新再来");
         }
         m_panel.stopTime();
      }
      
      public function openResultPanel() : void
      {
         m_resultPanel.show();
      }
   }
}

