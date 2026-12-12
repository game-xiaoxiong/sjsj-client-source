package subFuncControl.pkReward2v2
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import func.yecha.data.YechaDreamConfigData;
   import func.yecha.data.YechaDreamConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   
   public class PkReward2v2Control extends EventDispatcher
   {
      
      public static const FUNC_LEITAI:int = 1;
      
      private static var g_instance:PkReward2v2Control;
      
      private var m_funcData:PkReward2v2Data;
      
      private var m_needUpdateDic:Dictionary;
      
      private var m_outerNeedUpdateArr:Array = [];
      
      public function PkReward2v2Control()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_funcData = new PkReward2v2Data();
      }
      
      public static function getInstance() : PkReward2v2Control
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new PkReward2v2Control();
         return g_instance;
      }
      
      public function checkDreamCanReward(param1:int) : int
      {
         var _loc2_:YechaDreamConfigDataItem = YechaDreamConfigData.getInstance().getItem(param1);
         if(m_funcData.killCount >= _loc2_.killCnt)
         {
            if(m_funcData.rewared.indexOf(param1) == -1)
            {
               return 0;
            }
            return 2;
         }
         return 1;
      }
      
      public function get funcData() : PkReward2v2Data
      {
         return m_funcData;
      }
      
      public function set funcData(param1:PkReward2v2Data) : void
      {
         m_funcData = param1;
      }
      
      public function pushOuterUI(param1:int, param2:CommonSubUI) : void
      {
         if(m_needUpdateDic == null)
         {
            m_needUpdateDic = new Dictionary();
         }
         m_needUpdateDic[param1] = param2;
         if(m_outerNeedUpdateArr[param1] == 1)
         {
            param2.readyToUpdate();
            m_outerNeedUpdateArr[param1] == 0;
         }
      }
      
      public function updateOuterUI(param1:int) : void
      {
         if(m_needUpdateDic == null)
         {
            m_needUpdateDic = new Dictionary();
         }
         if(m_needUpdateDic[param1])
         {
            (m_needUpdateDic[param1] as CommonSubUI).readyToUpdate();
         }
         else
         {
            m_outerNeedUpdateArr[param1] = 1;
         }
      }
      
      public function update() : void
      {
      }
      
      public function requestFuncData(param1:uint, ... rest) : void
      {
         switch(int(param1) - 8722)
         {
            case 0:
               PkReward2v2Send.request_dream_battlefield_reward(rest[0]);
               break;
            case 4:
               PkReward2v2Send.request_dream_battlefield_data();
         }
      }
   }
}

