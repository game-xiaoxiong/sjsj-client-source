package func.swimming
{
   import cfg.Global;
   
   public class SwimmingData
   {
      
      private var m_xmlTask:Object;
      
      private var m_arrKeyState:Array = [];
      
      public function SwimmingData()
      {
         super();
         m_xmlTask = Global.g_ResourcesManager.getResXMLObject("propSwimmerTrialsTask");
      }
      
      public function getTaskXMLByID(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xmlTask)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.Id);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getTaskXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getTaskXMLByID(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function getTaskState(param1:int) : int
      {
         for each(var _loc2_:Array in m_arrKeyState)
         {
            if(_loc2_[0] == param1)
            {
               if(_loc2_[1] == 1)
               {
                  if(_loc2_[3] == 1)
                  {
                     return 2;
                  }
                  return 1;
               }
               return 0;
            }
         }
         return 0;
      }
      
      public function taskProgress(param1:int) : int
      {
         for each(var _loc2_:Array in m_arrKeyState)
         {
            if(_loc2_[0] == param1)
            {
               return _loc2_[2];
            }
         }
         return 0;
      }
      
      public function setData(param1:Array) : void
      {
         m_arrKeyState = param1;
         isShowSign();
      }
      
      private function isShowSign() : void
      {
         var _loc1_:int = 0;
         for each(var _loc2_:Array in m_arrKeyState)
         {
            if(_loc2_[1] == 1)
            {
               if(_loc2_[3] != 1)
               {
                  _loc1_++;
               }
            }
         }
      }
   }
}

