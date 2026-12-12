package net
{
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   
   public class SocketsBuffControl
   {
      
      private static var instance:SocketsBuffControl;
      
      private var m_excuteTimer:Timer;
      
      private var m_excuteDelay:int = 50;
      
      private var m_dataBuffs:Array;
      
      private var m_loginLoadingBuff:Array;
      
      private var m_holding:Boolean;
      
      public function SocketsBuffControl()
      {
         super();
         if(instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : SocketsBuffControl
      {
         if(instance == null)
         {
            instance = new SocketsBuffControl();
         }
         return instance;
      }
      
      private function init() : void
      {
         m_dataBuffs = [];
         m_excuteTimer = new Timer(m_excuteDelay);
         m_excuteTimer.addEventListener("timer",onTimer);
         m_loginLoadingBuff = [];
      }
      
      public function startHoldingWhenLoading() : void
      {
         m_holding = true;
      }
      
      public function releaseHoldingDatas() : void
      {
         var _loc1_:ByteArray = null;
         m_holding = false;
         while(m_loginLoadingBuff.length > 0)
         {
            _loc1_ = m_loginLoadingBuff.pop();
            Gateway.Callback(_loc1_);
         }
      }
      
      private function onTimer(param1:Event) : void
      {
         excuteData();
      }
      
      public function addData(param1:ByteArray) : void
      {
         if(m_holding == true)
         {
            m_loginLoadingBuff.unshift(param1);
         }
         else
         {
            Gateway.Callback(param1);
         }
      }
      
      private function excuteData() : void
      {
         if(m_dataBuffs.length <= 0)
         {
            return;
         }
         var _loc1_:ByteArray = m_dataBuffs.shift();
         Gateway.Callback(_loc1_);
      }
   }
}

