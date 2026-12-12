package control.load
{
   import cfg.staticCFG;
   import flash.system.System;
   
   public class LoadStatistic
   {
      
      private static var m_loadInfo:Array;
      
      private static var m_isOpen:Boolean;
      
      private static var index:int;
      
      private static var m_contentComponent:LoadStatisticPanel;
      
      public static const TYPE_BITMAP:int = 0;
      
      public static const TYPE_SWF:int = 1;
      
      public function LoadStatistic()
      {
         super();
      }
      
      public static function pushLoadInfo(param1:String, param2:int) : void
      {
         if(!m_isOpen)
         {
            return;
         }
         if(!m_loadInfo)
         {
            m_loadInfo = [];
         }
         if(!m_loadInfo[param2])
         {
            m_loadInfo[param2] = [];
         }
         if(!m_loadInfo[param2][param1])
         {
            m_loadInfo[param2][param1] = true;
            addLoadInfo(param1,param2);
         }
      }
      
      public static function getInfoString() : String
      {
         if(!m_loadInfo)
         {
            return "";
         }
         var _loc1_:String = "";
         index = 0;
         var _loc2_:int = TYPE_BITMAP;
         while(_loc2_ <= TYPE_SWF)
         {
            _loc1_ += getTypeString(m_loadInfo[_loc2_],_loc2_);
            _loc2_++;
         }
         return _loc1_;
      }
      
      private static function getTypeString(param1:Array, param2:int) : String
      {
         var _loc5_:String = null;
         if(!param1)
         {
            return "";
         }
         var _loc3_:String = "";
         var _loc4_:Array = [];
         for(_loc5_ in param1)
         {
            if(Boolean(param1[_loc5_]))
            {
               _loc4_.push(_loc5_);
            }
         }
         _loc4_.sort();
         for each(_loc5_ in _loc4_)
         {
            _loc3_ += getLoadStr(_loc5_,param2);
         }
         return _loc3_;
      }
      
      public static function openPanel() : void
      {
         m_isOpen = true;
         staticCFG.isStopPreload = true;
         showInfo();
      }
      
      public static function closePanel() : void
      {
         m_isOpen = false;
         staticCFG.isStopPreload = false;
         clearInfo();
      }
      
      public static function copyInfo() : void
      {
         var _loc1_:String = getInfoString();
         System.setClipboard(_loc1_);
      }
      
      private static function getLoadStr(param1:String, param2:int, param3:int = 0) : String
      {
         return param3 + "\t" + param1 + "\t" + "0\t" + param2 + "\t" + "\n";
      }
      
      private static function showInfo() : void
      {
         if(!m_contentComponent)
         {
            m_contentComponent = new LoadStatisticPanel();
         }
         m_contentComponent.show();
      }
      
      private static function clearInfo() : void
      {
         m_contentComponent.clear();
         m_contentComponent.hide();
      }
      
      private static function addLoadInfo(param1:String, param2:int) : void
      {
         var _loc3_:String = getLoadStr(param1,param2);
         m_contentComponent.addInfo(_loc3_);
      }
   }
}

