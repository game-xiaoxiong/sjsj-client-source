package control.broadcastControl
{
   import flash.utils.Dictionary;
   import net.protocol.broadcast.BroadcastSend;
   import utils.DateManage;
   
   public class BroadcastControl
   {
      
      private static const REQUEST_CD:int = 30;
      
      private static const RE_REQUEST_CD:int = 600;
      
      private static var g_instance:BroadcastControl;
      
      private var m_broadcastDic:Dictionary = new Dictionary();
      
      private var m_announceInfoArr:Array = [];
      
      private var m_requestCDArr:Array = [];
      
      public function BroadcastControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initName();
      }
      
      public static function getInstance() : BroadcastControl
      {
         if(!g_instance)
         {
            g_instance = new BroadcastControl();
         }
         return g_instance;
      }
      
      public function generateContent(param1:Array) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = param1[0].toString();
         _loc2_ = 1;
         while(_loc2_ < param1.length)
         {
            _loc3_ += " " + param1[_loc2_];
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function sendOneAnnounce(param1:int, param2:String) : void
      {
         pushMyAnnounce(param1,param2);
         BroadcastSend.requestBroadCast(param1,param2);
      }
      
      public function requestBroadcastData(param1:int) : void
      {
         BroadcastSend.requestBroadCastData(param1);
      }
      
      public function receiveBroadcastData(param1:int, param2:Array) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         if(param1 == 0)
         {
            _loc4_ = "";
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               if((param2[_loc3_] as BroadcastData).playerName == _loc4_)
               {
                  param2.splice(_loc3_ - 1,1);
               }
               else
               {
                  _loc4_ = param2[_loc3_].playerName;
                  _loc3_++;
               }
            }
         }
         m_announceInfoArr[param1] = param2;
      }
      
      private function pushMyAnnounce(param1:int, param2:String) : void
      {
         m_announceInfoArr[param1].push(new BroadcastData(0,param1,param2));
      }
      
      public function getOneAnnouceData(param1:int) : BroadcastData
      {
         var _loc2_:BroadcastData = null;
         var _loc3_:Array = m_announceInfoArr[param1];
         if(_loc3_.length != 0)
         {
            _loc2_ = _loc3_.pop();
         }
         if(!_loc2_)
         {
            if(!DateManage.getInstance().checkIsInCD(int(m_requestCDArr[param1]),30))
            {
               this.m_requestCDArr[param1] = int(DateManage.getInstance().getTime().time / 1000);
               BroadcastSend.requestBroadCastData(param1);
            }
         }
         else if(!DateManage.getInstance().checkIsInCD(int(m_requestCDArr[param1]),600))
         {
            m_requestCDArr[param1] = int(DateManage.getInstance().getTime().time / 1000);
            BroadcastSend.requestBroadCastData(param1);
         }
         if(!_loc2_)
         {
            _loc2_ = new BroadcastData(0,param1);
         }
         return _loc2_;
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ <= 1)
         {
            m_announceInfoArr[_loc1_] = [];
            _loc1_++;
         }
      }
   }
}

