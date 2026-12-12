package func.anniversary.handBookTask
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import func.anniversary.handBookTask.puzzlePanel.AnniversaryPuzzleRewardPanel;
   import func.anniversary.handBookTask.taskPanel.AnniversaryTaskPanel;
   import ui.PopUpControl;
   import utils.CommonUtils;
   
   public class AnniversaryHandBookControl
   {
      
      private static var m_instance:AnniversaryHandBookControl;
      
      private var m_handBookTaskArr:Array;
      
      private var m_handBookTaskDic:Dictionary;
      
      private var m_puzzleRewardDic:Dictionary;
      
      private var m_puzzlePieceName:String;
      
      private var m_rewardPanel:AnniversaryTaskPanel;
      
      private var m_puzzleRewardPanel:AnniversaryPuzzleRewardPanel;
      
      private var m_puzzleArr:Array;
      
      public function AnniversaryHandBookControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : AnniversaryHandBookControl
      {
         if(!m_instance)
         {
            m_instance = new AnniversaryHandBookControl();
         }
         return m_instance;
      }
      
      private function initData() : void
      {
         initHandBookTaskData();
         initPuzzleRewardData();
      }
      
      private function initHandBookTaskData() : void
      {
         var _loc1_:AnniversaryHandBookTaskData = null;
         m_handBookTaskArr = [];
         m_handBookTaskDic = new Dictionary();
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propAnniversaryTask");
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new AnniversaryHandBookTaskData(_loc3_);
               m_handBookTaskDic[_loc1_.taskId] = _loc1_;
               m_handBookTaskArr.push(_loc1_);
            }
         }
      }
      
      private function initPuzzleRewardData() : void
      {
         var _loc1_:String = null;
         var _loc4_:PropBaseData = null;
         m_puzzleRewardDic = new Dictionary();
         if(GameData.me.sex == 1)
         {
            m_puzzlePieceName = "Fla_Puzzle_OnePiece_Boy";
            _loc1_ = "RewardListMale";
         }
         else
         {
            m_puzzlePieceName = "Fla_Puzzle_OnePiece_Girl";
            _loc1_ = "RewardListFemale";
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propJigsawReward");
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = CommonUtils.readRewardArrFromXML(_loc3_[_loc1_])[0];
               m_puzzleRewardDic[int(_loc3_["JigsawId"])] = _loc4_;
            }
         }
      }
      
      public function changeTaskStatus(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:AnniversaryHandBookTaskData = m_handBookTaskDic[param1];
         if(_loc4_)
         {
            _loc4_.subTask.state = param3 + param2;
         }
      }
      
      public function getTaskDataByIndex(param1:int) : AnniversaryHandBookTaskData
      {
         return m_handBookTaskArr[param1];
      }
      
      public function receiveTaskDada(param1:Array) : void
      {
         for each(var _loc2_:OneTaskData in param1)
         {
            if(_loc2_)
            {
               m_handBookTaskDic[_loc2_.taskId].subTask.state = _loc2_.hasReward + _loc2_.status;
            }
         }
      }
      
      public function getPuzzleRewardById(param1:int) : PropBaseData
      {
         return m_puzzleRewardDic[param1];
      }
      
      public function get puzzlePieceName() : String
      {
         return m_puzzlePieceName;
      }
      
      public function checkShouldSend() : Boolean
      {
         var _loc1_:int = int(m_handBookTaskDic[1].subTask.state);
         return _loc1_ == 0;
      }
      
      public function chooseOneTask(param1:int) : void
      {
         if(!m_rewardPanel)
         {
            m_rewardPanel = new AnniversaryTaskPanel();
         }
         m_rewardPanel.setData(m_handBookTaskDic[param1]);
         m_rewardPanel.show();
      }
      
      public function openPuzzleRewardPanel() : void
      {
         if(!m_puzzleRewardPanel)
         {
            m_puzzleRewardPanel = new AnniversaryPuzzleRewardPanel();
         }
         if(m_puzzleRewardPanel.isPopUp)
         {
            PopUpControl.switchWindowToTop(m_puzzleRewardPanel);
         }
         else
         {
            m_puzzleRewardPanel.show();
         }
      }
      
      public function closePuzzleRewardPanel() : void
      {
         if(m_puzzleRewardPanel && m_puzzleRewardPanel.isPopUp)
         {
            m_puzzleRewardPanel.hide();
         }
      }
      
      public function receivePuzzleInfo(param1:Array) : void
      {
         m_puzzleArr = param1;
      }
      
      public function getPuzzleStatusById(param1:int) : int
      {
         if(m_puzzleArr)
         {
            return m_puzzleArr[param1];
         }
         return 0;
      }
      
      public function receivePuzzleReward(param1:int) : void
      {
         var _loc2_:PropBaseData = m_puzzleRewardDic[param1];
         if(_loc2_)
         {
            AchieveRewardControl.getInstance().openOneInfoPanel(_loc2_);
         }
      }
   }
}

