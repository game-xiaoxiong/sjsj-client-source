package ui.room.Speed
{
   import Loading.LoadingConf;
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class SpeedRankDataControl
   {
      
      private static var m_instance:SpeedRankDataControl;
      
      private var m_data:Vector.<SpeedRankData>;
      
      private var m_preFirst:SpeedRankData;
      
      private var m_secondTime:int;
      
      private var m_historyArr:Array;
      
      private var m_topsSpeedBoardData:Dictionary = new Dictionary();
      
      private var m_dicTopsSpeedHistory:Dictionary = new Dictionary();
      
      public function SpeedRankDataControl()
      {
         super();
         m_data = new Vector.<SpeedRankData>();
         m_historyArr = [];
         initHistoryArr();
         initTopsSpeedHitory();
      }
      
      public static function getInstance() : SpeedRankDataControl
      {
         if(m_instance == null)
         {
            m_instance = new SpeedRankDataControl();
         }
         return m_instance;
      }
      
      private function initHistoryArr() : void
      {
         var _loc12_:Object = null;
         var _loc14_:SpeedRankData = null;
         var _loc16_:Vector.<SpeedRankItemData> = undefined;
         var _loc1_:SpeedRankItemData = null;
         var _loc15_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc3_:Date = null;
         var _loc10_:Number = NaN;
         var _loc17_:int = 0;
         var _loc11_:int = 0;
         var _loc13_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("propSpeedCompeteHistory");
         for each(_loc12_ in _loc2_)
         {
            if(!(_loc12_ is String))
            {
               _loc16_ = new Vector.<SpeedRankItemData>();
               _loc6_ = 0;
               while(_loc6_ < 3)
               {
                  _loc1_ = new SpeedRankItemData();
                  _loc15_ = (_loc12_["player" + (_loc6_ + 1)] as String).split(";");
                  _loc7_ = 0;
                  while(_loc7_ < _loc15_.length)
                  {
                     _loc5_ = (_loc15_[_loc7_] as String).split(",");
                     if(_loc7_ == 0)
                     {
                        _loc1_.playerName = _loc5_[0];
                        _loc1_.vip_status = int(_loc5_[1]);
                        _loc1_.playerId = int(_loc5_[2]);
                        _loc1_.playerSex = int(_loc5_[3]);
                     }
                     else
                     {
                        _loc1_.addOneSoul(int(_loc5_[0]),0,int(_loc5_[1]),0,0);
                     }
                     _loc7_++;
                  }
                  _loc16_.push(_loc1_);
                  _loc6_++;
               }
               _loc8_ = String(_loc12_.refreshTime);
               _loc9_ = _loc8_.split(",");
               _loc3_ = new Date(int(_loc9_[0]),int(_loc9_[1]) - 1,int(_loc9_[2]),23,30,0,0);
               _loc10_ = _loc3_.time;
               _loc14_ = new SpeedRankData(_loc12_.Id,_loc12_.time,_loc16_,_loc10_ / 1000);
               _loc17_ = DateManage.getInstance().getTime().time / 1000;
               _loc11_ = 604800;
               _loc13_ = _loc10_ / 1000;
               if(_loc13_ < _loc17_)
               {
                  _loc4_ = (_loc17_ - _loc13_) / _loc11_;
                  if(_loc4_ >= 1)
                  {
                     m_historyArr[_loc4_] = _loc14_;
                  }
               }
            }
         }
      }
      
      public function pushData(param1:SpeedRankData) : void
      {
         m_data.push(param1);
      }
      
      public function pushHistory(param1:int, param2:SpeedRankData) : void
      {
         var _loc6_:String = null;
         var _loc4_:int = 0;
         if(param1 == 0)
         {
            m_preFirst = param2;
            this.secondTime = param2.secondTime;
         }
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            _loc6_ = this.getRankDataInfo(param2);
            trace("距离本周第过了",param1 + 1,"周的第一名的名信息:",_loc6_);
         }
         var _loc7_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc5_:int = 604800;
         var _loc3_:int = param2.refreshTime;
         if(_loc3_ < _loc7_)
         {
            _loc4_ = (_loc7_ - _loc3_) / _loc5_;
            if(!m_historyArr[_loc4_])
            {
               m_historyArr[_loc4_] = param2;
            }
         }
      }
      
      private function getRankDataInfo(param1:SpeedRankData) : String
      {
         var _loc2_:SpeedRankItemData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = "";
         _loc5_ = _loc5_ + (param1.time + "\t");
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = param1.getPlayerInfoByIndex(_loc3_);
            if(_loc2_)
            {
               _loc5_ += "{";
               _loc5_ = _loc5_ + "{" + _loc2_.playerName + "," + _loc2_.vip_status + "," + _loc2_.playerId + "," + _loc2_.playerSex + "}";
               _loc4_ = 0;
               while(_loc4_ < 4)
               {
                  _loc5_ = _loc5_ + "," + _loc2_.getSoulInfoStr(_loc4_);
                  _loc4_++;
               }
               _loc5_ += "}";
            }
            _loc5_ += "\t";
            _loc3_++;
         }
         return _loc5_;
      }
      
      public function showSpeedCompeteDataStr() : String
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc2_:SpeedRankData = null;
         var _loc1_:String = "";
         _loc3_ = m_historyArr.length - 1;
         while(_loc3_ >= 0)
         {
            if(m_historyArr[_loc3_])
            {
               _loc2_ = m_historyArr[_loc3_];
               _loc4_ = this.getRankDataInfo(_loc2_);
            }
            else
            {
               _loc4_ = "";
            }
            _loc1_ += m_historyArr.length - _loc3_ + "\t" + _loc4_ + "\n";
            _loc3_--;
         }
         return _loc1_;
      }
      
      public function getHistoryDataByIndex(param1:int) : SpeedRankData
      {
         return m_historyArr[param1 - 1] as SpeedRankData;
      }
      
      public function get historyNum() : int
      {
         return m_historyArr.length;
      }
      
      public function getDataByIndex(param1:int) : SpeedRankData
      {
         if(param1 >= m_data.length)
         {
            return null;
         }
         return m_data[param1];
      }
      
      public function get preFirstData() : SpeedRankData
      {
         return this.m_preFirst;
      }
      
      public function set secondTime(param1:int) : void
      {
         this.m_secondTime = param1;
      }
      
      public function get length() : int
      {
         return m_data.length;
      }
      
      public function clearData() : void
      {
         while(m_data.length > 0)
         {
            m_data.pop();
         }
      }
      
      public function clearTopsSpeedBoardData(param1:int) : void
      {
         var _loc2_:Vector.<SpeedRankData> = undefined;
         if(m_topsSpeedBoardData.hasOwnProperty(param1))
         {
            _loc2_ = m_topsSpeedBoardData[param1];
            while(_loc2_.length > 0)
            {
               _loc2_.pop();
            }
         }
      }
      
      public function pushTopsSpeedBoardData(param1:SpeedRankData, param2:int) : void
      {
         var _loc3_:Vector.<SpeedRankData> = undefined;
         if(m_topsSpeedBoardData.hasOwnProperty(param2))
         {
            _loc3_ = m_topsSpeedBoardData[param2];
            _loc3_.push(param1);
         }
         else
         {
            _loc3_ = new Vector.<SpeedRankData>();
            _loc3_.push(param1);
            m_topsSpeedBoardData[param2] = _loc3_;
         }
      }
      
      public function getTopsSpeedDataByIndex(param1:int, param2:int) : SpeedRankData
      {
         var _loc3_:Vector.<SpeedRankData> = undefined;
         if(m_topsSpeedBoardData.hasOwnProperty(param2))
         {
            _loc3_ = m_topsSpeedBoardData[param2];
            if(param1 >= _loc3_.length)
            {
               return null;
            }
            return _loc3_[param1];
         }
         return null;
      }
      
      private function initTopsSpeedHitory() : void
      {
         var _loc13_:Object = null;
         var _loc16_:SpeedRankData = null;
         var _loc18_:Vector.<SpeedRankItemData> = undefined;
         var _loc1_:SpeedRankItemData = null;
         var _loc17_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc4_:Date = null;
         var _loc12_:Number = NaN;
         var _loc19_:int = 0;
         var _loc3_:int = 0;
         var _loc15_:int = 0;
         var _loc6_:int = 0;
         var _loc14_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:Object = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("propTopsSpeedCompeteHistory");
         for each(_loc13_ in _loc2_)
         {
            if(!(_loc13_ is String))
            {
               _loc18_ = new Vector.<SpeedRankItemData>();
               _loc8_ = 0;
               while(_loc8_ < 3)
               {
                  _loc1_ = new SpeedRankItemData();
                  _loc17_ = (_loc13_["player" + (_loc8_ + 1)] as String).split(";");
                  _loc9_ = 0;
                  while(_loc9_ < _loc17_.length)
                  {
                     _loc7_ = (_loc17_[_loc9_] as String).split(",");
                     if(_loc9_ == 0)
                     {
                        _loc1_.playerName = _loc7_[0];
                        _loc1_.vip_status = int(_loc7_[1]);
                        _loc1_.playerId = int(_loc7_[2]);
                        _loc1_.playerSex = int(_loc7_[3]);
                     }
                     else
                     {
                        _loc1_.addOneSoul(int(_loc7_[0]),0,int(_loc7_[1]),0,0);
                     }
                     _loc9_++;
                  }
                  _loc18_.push(_loc1_);
                  _loc8_++;
               }
               _loc10_ = String(_loc13_.refreshTime);
               _loc11_ = _loc10_.split(",");
               _loc4_ = new Date(int(_loc11_[0]),int(_loc11_[1]) - 1,int(_loc11_[2]),23,30,0,0);
               _loc12_ = _loc4_.time;
               _loc16_ = new SpeedRankData(_loc13_.Id,_loc13_.time,_loc18_,_loc12_ / 1000);
               _loc16_.timeStr = _loc10_;
               _loc19_ = DateManage.getInstance().getTime().time / 1000;
               _loc3_ = 86400;
               _loc15_ = _loc12_ / 1000;
               if(_loc15_ < _loc19_)
               {
                  _loc6_ = (_loc19_ - _loc15_) / _loc3_;
                  if(_loc6_ >= 1)
                  {
                     _loc14_ = int(_loc13_.passId);
                     if(m_dicTopsSpeedHistory.hasOwnProperty(_loc14_))
                     {
                        _loc5_ = m_dicTopsSpeedHistory[_loc14_];
                        _loc5_[_loc6_] = _loc16_;
                     }
                     else
                     {
                        _loc5_ = [];
                        _loc5_[_loc6_] = _loc16_;
                        m_dicTopsSpeedHistory[_loc14_] = _loc5_;
                     }
                  }
               }
            }
         }
      }
      
      public function pushTopsSpeedHistory(param1:int, param2:SpeedRankData, param3:int) : void
      {
         var _loc9_:String = null;
         var _loc5_:Date = null;
         var _loc8_:int = 0;
         var _loc7_:Array = null;
         if(param1 == 0)
         {
         }
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            _loc9_ = this.getRankDataInfo(param2);
            trace("距离本周第过了",param1 + 1,"周的第一名的名信息:",_loc9_);
         }
         var _loc10_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc6_:int = 86400;
         var _loc4_:int = param2.refreshTime;
         if(_loc4_ < _loc10_)
         {
            _loc5_ = new Date(_loc4_ * 1000);
            param2.timeStr = _loc5_.fullYear + "," + (_loc5_.month + 1) + "," + _loc5_.date;
            _loc8_ = (_loc10_ - _loc4_) / _loc6_;
            if(m_dicTopsSpeedHistory.hasOwnProperty(param3))
            {
               _loc7_ = m_dicTopsSpeedHistory[param3];
               _loc7_[_loc8_] = param2;
            }
            else
            {
               _loc7_ = [];
               _loc7_[_loc8_] = param2;
               m_dicTopsSpeedHistory[param3] = _loc7_;
            }
         }
      }
      
      public function hasGetTopsSpeedHistory(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         if(m_dicTopsSpeedHistory.hasOwnProperty(param1))
         {
            _loc2_ = m_dicTopsSpeedHistory[param1];
            if(_loc2_[1])
            {
               return true;
            }
            return false;
         }
         return false;
      }
      
      public function getTopsSpeedHistoryDataByIndex(param1:int, param2:int) : SpeedRankData
      {
         var _loc3_:Array = null;
         if(m_dicTopsSpeedHistory.hasOwnProperty(param2))
         {
            _loc3_ = m_dicTopsSpeedHistory[param2];
            return _loc3_[param1 - 1] as SpeedRankData;
         }
         return null;
      }
      
      public function getTopsSpeedHistoryNum(param1:int) : int
      {
         var _loc2_:Array = null;
         if(m_dicTopsSpeedHistory.hasOwnProperty(param1))
         {
            _loc2_ = m_dicTopsSpeedHistory[param1];
            return _loc2_.length;
         }
         return 0;
      }
   }
}

