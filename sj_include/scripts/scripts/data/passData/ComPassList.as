package data.passData
{
   import data.GameData;
   import flash.events.EventDispatcher;
   import signal.SignalManager;
   import signal.SignalMsg;
   import utils.HashMap;
   
   public class ComPassList extends EventDispatcher
   {
      
      private var m_comPassMap:HashMap = new HashMap();
      
      public function ComPassList()
      {
         super();
      }
      
      public function init(param1:Array) : void
      {
         var _loc3_:ComPassData = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_] as ComPassData;
            this.m_comPassMap.put(_loc3_.passId,_loc3_);
            _loc2_++;
         }
      }
      
      public function haveComPass(param1:int) : Boolean
      {
         return this.m_comPassMap.containsKey(param1);
      }
      
      public function isPlayPass(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 1;
         while(_loc3_ < 5)
         {
            _loc2_ = param1 + _loc3_;
            if(this.haveComPass(_loc2_))
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function isFinishPass(param1:int) : Boolean
      {
         if(this.haveComPass(param1))
         {
            return true;
         }
         var _loc2_:int = 0;
         var _loc3_:int = 1;
         while(_loc3_ < 5)
         {
            _loc2_ = param1 + _loc3_;
            if(this.haveComPass(_loc2_))
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getDreamState(param1:DreamData) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:Array = new Array();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < param1.passList.length)
         {
            _loc3_ = param1.id * 1000 + param1.passList[_loc4_] * 10;
            _loc5_ = int(param1.passLimit[_loc4_]);
            if(_loc5_ == 0)
            {
               if(this.isPlayPass(_loc3_))
               {
                  _loc2_.push(2);
               }
               else
               {
                  _loc2_.push(1);
               }
            }
            else if(!this.isFinishPass(_loc5_))
            {
               _loc2_.push(0);
            }
            else if(this.isPlayPass(_loc3_))
            {
               _loc2_.push(2);
            }
            else
            {
               _loc2_.push(1);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getComPass(param1:int) : ComPassData
      {
         return this.m_comPassMap.getValue(param1);
      }
      
      public function getPassComCount(param1:int) : int
      {
         var _loc2_:ComPassData = this.m_comPassMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.finishCount;
         }
         return 0;
      }
      
      private function onNeedNtfNewPass(param1:PassData) : Boolean
      {
         var _loc2_:DreamData = GameData.g_dreamKeyBox.getValue(param1.dreamId);
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc3_:int = _loc2_.getPassIndex(param1.id);
         if(_loc3_ == -1)
         {
            return false;
         }
         var _loc4_:int = int(_loc2_.passLimit[_loc3_]);
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         while(_loc6_ < 4)
         {
            _loc5_ = _loc4_ + _loc6_;
            if(this.m_comPassMap.getValue(_loc5_) != null)
            {
               return false;
            }
            _loc6_++;
         }
         return true;
      }
      
      public function onPassPass(param1:int) : void
      {
         var _loc3_:Date = null;
         var _loc4_:PassData = null;
         var _loc2_:ComPassData = this.m_comPassMap.getValue(param1);
         if(_loc2_ == null)
         {
            _loc2_ = new ComPassData();
            _loc3_ = new Date();
            _loc2_.finishTimeNum = int(_loc3_.getTime() / 1000);
            _loc2_.finishCount = 1;
            _loc2_.passId = param1;
            if(_loc2_.passData.NextPassId != 0)
            {
               _loc4_ = GameData.g_passKeyBox.getValue(_loc2_.passData.NextPassId);
               if(_loc4_ == null || !this.onNeedNtfNewPass(_loc4_))
               {
                  this.m_comPassMap.put(_loc2_.passId,_loc2_);
                  return;
               }
               SignalManager.getLoaclSignal(SignalMsg.startNewDreamMovie).dispatch(_loc2_.passData.NextPassId);
            }
            this.m_comPassMap.put(_loc2_.passId,_loc2_);
            return;
         }
         ++_loc2_.finishCount;
      }
      
      public function setPassFinishCount(param1:int, param2:int) : void
      {
         var _loc4_:Date = null;
         var _loc5_:PassData = null;
         var _loc3_:ComPassData = this.m_comPassMap.getValue(param1);
         if(_loc3_ == null)
         {
            _loc3_ = new ComPassData();
            _loc4_ = new Date();
            _loc3_.finishTimeNum = int(_loc4_.getTime() / 1000);
            _loc3_.finishCount = 1;
            _loc3_.passId = param1;
            if(_loc3_.passData.NextPassId != 0)
            {
               _loc5_ = GameData.g_passKeyBox.getValue(_loc3_.passData.NextPassId);
               if(_loc5_ == null || !this.onNeedNtfNewPass(_loc5_))
               {
                  this.m_comPassMap.put(_loc3_.passId,_loc3_);
                  return;
               }
               SignalManager.getLoaclSignal(SignalMsg.startNewDreamMovie).dispatch(_loc3_.passData.NextPassId);
            }
            this.m_comPassMap.put(_loc3_.passId,_loc3_);
         }
         _loc3_.finishCount = param2;
      }
   }
}

