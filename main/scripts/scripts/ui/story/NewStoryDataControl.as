package ui.story
{
   import cfg.Global;
   
   public class NewStoryDataControl
   {
      
      private static var g_instance:NewStoryDataControl;
      
      public var playStory:Boolean;
      
      private var m_dataArr:Array;
      
      public function NewStoryDataControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("StoryDataControl是单例");
         }
         init();
      }
      
      public static function getInstance() : NewStoryDataControl
      {
         if(!g_instance)
         {
            g_instance = new NewStoryDataControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         var _loc3_:XML = null;
         m_dataArr = [];
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("NewStory");
         if(!_loc1_)
         {
            throw new Error("StoryDataControl: NewStory.xml 缺失！！！");
         }
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            this.parseToStoryData(_loc3_);
         }
      }
      
      private function parseToStoryData(param1:XML) : void
      {
         var _loc2_:NewStoryDialogData = new NewStoryDialogData(param1);
         if(!this.m_dataArr[_loc2_.storyId])
         {
            this.m_dataArr[_loc2_.storyId] = [];
         }
         this.m_dataArr[_loc2_.storyId][_loc2_.stepId] = _loc2_;
      }
      
      public function getStoryStepArr(param1:int) : Array
      {
         return this.m_dataArr[param1];
      }
      
      public function getStoryStep(param1:int, param2:int) : NewStoryDialogData
      {
         if(this.m_dataArr[param1])
         {
            return this.m_dataArr[param1][param2];
         }
         return null;
      }
      
      public function setStorySetpArr(param1:int, param2:Array) : void
      {
         this.m_dataArr[param1] = param2;
      }
      
      public function resetAllStory() : void
      {
         init();
      }
   }
}

