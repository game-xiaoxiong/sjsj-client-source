package func.barracks.data
{
   import animation.ITween;
   import control.TweenControl;
   import control.data.DataBackpackControl;
   import data.soul.SoulModel;
   import flash.utils.Dictionary;
   import func.barracks.BarracksModule;
   import func.nation.UnitedNationsModule;
   import module.AbsModule;
   
   public class BarracksDataControl extends AbsModule implements ITween
   {
      
      private static var m_instance:BarracksDataControl;
      
      public static const IS_CMD:int = 7;
      
      public static const IS_MEM:int = 3;
      
      private static const LIMIT_TIME:int = 300000;
      
      private var m_barracksId:int;
      
      public var close_barracks:Boolean;
      
      public var status:int;
      
      public var myLevel:int;
      
      public var isInList:Boolean;
      
      public var myData:BarracksPlayerData;
      
      public var quit_time_stamp:int;
      
      public var cmdData:BarracksPlayerData;
      
      public var topData:BarracksPlayerData;
      
      private var m_memVec:Vector.<BarracksPlayerData>;
      
      private var m_memItem:BarracksPlayerData;
      
      public var weekBestPlayer:BarracksPlayerData;
      
      public var rewardState:Array;
      
      public var campInfo:Dictionary;
      
      private var m_counter:int;
      
      public var no_limit:Boolean = true;
      
      private var m_barracksName:String;
      
      public function BarracksDataControl()
      {
         super();
         if(m_instance)
         {
            throw Error("BarracksDataControl是单例");
         }
         initData();
      }
      
      public static function getInstance() : BarracksDataControl
      {
         if(!m_instance)
         {
            m_instance = new BarracksDataControl();
         }
         return m_instance;
      }
      
      public function get barracksName() : String
      {
         return m_barracksName;
      }
      
      public function set barracksName(param1:String) : void
      {
         m_barracksName = param1;
      }
      
      public function get barracksId() : int
      {
         return m_barracksId;
      }
      
      public function set barracksId(param1:int) : void
      {
         m_barracksId = param1;
      }
      
      private function initData() : void
      {
         m_memVec = new Vector.<BarracksPlayerData>();
         cmdData = new BarracksPlayerData();
         topData = new BarracksPlayerData();
         weekBestPlayer = new BarracksPlayerData();
         campInfo = new Dictionary();
         campInfo[1] = 1;
         campInfo[2] = 0;
         campInfo[3] = 0;
         campInfo[4] = 0;
      }
      
      private function compare(param1:BarracksPlayerData, param2:BarracksPlayerData) : int
      {
         var _loc3_:int = int(param1.hashData[10]);
         var _loc4_:int = int(param2.hashData[10]);
         var _loc6_:int = int(param1.hashData[11]);
         var _loc8_:int = int(param2.hashData[11]);
         var _loc7_:int = int(param1.hashData[5]);
         var _loc5_:int = int(param2.hashData[5]);
         if(_loc3_ >= _loc4_)
         {
            return 1;
         }
         if(_loc6_ >= _loc8_)
         {
            return 1;
         }
         if(_loc7_ >= _loc5_)
         {
            return 1;
         }
         return -1;
      }
      
      public function calculateLevel() : Boolean
      {
         myLevel = SoulModel.getInstance().getMaxLevel();
         var _loc1_:int = DataBackpackControl.getInstance().getMaxLevel();
         if(myLevel < _loc1_)
         {
            return false;
         }
         return true;
      }
      
      public function getMemberByIndex(param1:int) : BarracksPlayerData
      {
         if(m_memVec && m_memVec.length > param1)
         {
            return m_memVec[param1];
         }
         return null;
      }
      
      public function getActiveMember() : void
      {
         m_memVec.sort(compare);
         if(m_memVec.length > 0)
         {
            topData = m_memVec[0] as BarracksPlayerData;
         }
         else
         {
            topData = null;
         }
      }
      
      public function clearMemberData() : void
      {
         while(m_memVec.length > 0)
         {
            m_memVec.pop();
         }
      }
      
      public function pushData(param1:BarracksPlayerData) : void
      {
         m_memVec.push(param1);
      }
      
      public function getRewardSuccess(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:BarracksPlayerData = null;
         if(param2 == 4)
         {
            this.campInfo[6] = param3;
         }
         else if(param2 == 3)
         {
            this.campInfo[5] = param3;
         }
         else if(param2 == 5)
         {
            this.campInfo[4] = this.campInfo[2] - param3;
         }
         else if(param2 == 6)
         {
            _loc4_ = this.campInfo[8] - param3;
            this.campInfo[8] = param3;
            UnitedNationsModule.getInstance().getGoloryFromBarracks(_loc4_);
         }
         else
         {
            for each(_loc5_ in this.m_memVec)
            {
               if(_loc5_.playerData.id != param1)
               {
                  continue;
               }
               switch(param2 - 1)
               {
                  case 0:
                     _loc5_.hashData[10] = param3;
                     break;
                  case 1:
                     _loc5_.hashData[11] = param3;
               }
            }
         }
         BarracksModule.getInstance().updatePanel();
      }
      
      public function resetCount() : void
      {
         m_counter = 0;
         no_limit = false;
         TweenControl.getInstance().addTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_counter += param1;
         if(m_counter > 300000)
         {
            no_limit = true;
         }
         if(no_limit)
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
   }
}

