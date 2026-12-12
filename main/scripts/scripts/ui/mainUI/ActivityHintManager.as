package ui.mainUI
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import utils.DateManage;
   
   public class ActivityHintManager
   {
      
      private static var g_instance:ActivityHintManager;
      
      private var m_hintList:Array;
      
      public function ActivityHintManager()
      {
         super();
         init();
      }
      
      public static function getInstance() : ActivityHintManager
      {
         if(!g_instance)
         {
            g_instance = new ActivityHintManager();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_hintList = [];
         TimeManage.getInstance().add(10000,updateHintList);
      }
      
      public function pushHint(param1:MovieClip, param2:Array) : void
      {
         m_hintList.push({
            "content":param1,
            "info":param2
         });
      }
      
      public function updateHintList() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         for each(var _loc1_:Object in m_hintList)
         {
            updateOneHint(_loc1_,_loc2_);
         }
      }
      
      private function updateOneHint(param1:Object, param2:int) : void
      {
         var _loc5_:MovieClip = param1.content;
         var _loc4_:Array = param1.info;
         for each(var _loc3_:Object in _loc4_)
         {
            if(int(_loc3_.startTime < param2) && int(_loc3_.endTime > param2))
            {
               _loc5_.visible = true;
               (_loc5_["fla_txtContent"] as TextField).text = _loc3_.describe;
               return;
            }
         }
         _loc5_.visible = false;
      }
   }
}

