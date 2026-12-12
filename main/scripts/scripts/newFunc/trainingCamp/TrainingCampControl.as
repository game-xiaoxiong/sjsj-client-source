package newFunc.trainingCamp
{
   import cfg.Global;
   import cookie.CacheData;
   import newFunc.ActivitySend;
   import newFunc.lvBuActivity.LvBuActivityControl;
   import ui.story.NewStoryModule;
   import ui.topButton.TopButtonControl;
   import utils.StringUtil;
   
   public class TrainingCampControl
   {
      
      private static var m_instance:TrainingCampControl;
      
      private var m_panel:TrainingCampPanel;
      
      public var taskList:Array;
      
      public var score:int;
      
      public var day:int;
      
      public var taskArr:Array;
      
      public var rewardArr:Array;
      
      public function TrainingCampControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : TrainingCampControl
      {
         if(!m_instance)
         {
            m_instance = new TrainingCampControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TrainingCampPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            ActivitySend.requestTrainingCampData();
            if(LvBuActivityControl.getInstance().checkShowNewStory(300531))
            {
               NewStoryModule.getInstance().startStory(300531);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",300531);
            }
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      private function initData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         veteranReturnData = Global.g_ResourcesManager.getResXMLObject("propTrainingCamp");
         taskList = [];
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            taskList[_loc3_] = [];
            _loc3_++;
         }
         for each(var _loc2_:Object in veteranReturnData)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = int(_loc2_["Day"]);
               (taskList[_loc1_ - 1] as Array).push(_loc2_);
            }
         }
      }
      
      public function getTaskDay(param1:int, param2:*) : Object
      {
         if(taskList)
         {
            if(taskList[param1])
            {
               if(taskList[param1][param2])
               {
                  return taskList[param1][param2];
               }
            }
         }
         return null;
      }
      
      public function getTaskArr(param1:int) : Array
      {
         if(taskArr)
         {
            if(taskArr)
            {
               return taskArr[param1];
            }
         }
         return [0,0];
      }
      
      public function checkAllTaskComplete(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:Array = null;
         if(this.taskList && this.taskList.length > 0)
         {
            _loc2_ = this.taskList[param1];
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               _loc5_ = getTaskArr(_loc3_["Id"]);
               if(_loc5_)
               {
                  if(_loc5_[1] == 0 && _loc5_[0] >= int(_loc3_["Progress"]))
                  {
                     return true;
                  }
               }
               _loc4_++;
            }
         }
         return false;
      }
      
      public function checkRedRot() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(55);
         var _loc2_:Array = StringUtil.extractStringToNumberArray(_loc1_["Param2"]);
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            if(rewardArr)
            {
               if(score >= _loc2_[_loc4_] && !rewardArr[_loc4_])
               {
                  return true;
               }
            }
            _loc4_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            if(checkAllTaskComplete(_loc3_))
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}

