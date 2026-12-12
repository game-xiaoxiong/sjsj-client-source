package control.data
{
   import data.propData.WeaponGhostData;
   import flash.utils.Dictionary;
   
   public class DataWeaponGhostControl
   {
      
      private static var g_instance:DataWeaponGhostControl;
      
      private var m_dic:Dictionary;
      
      private var m_curItemNum:int;
      
      private var m_maxItemNum:int;
      
      private var m_weaponGodstNum:Dictionary;
      
      public function DataWeaponGhostControl()
      {
         super();
         m_dic = new Dictionary();
         m_weaponGodstNum = new Dictionary();
      }
      
      public static function getInstance() : DataWeaponGhostControl
      {
         if(!g_instance)
         {
            g_instance = new DataWeaponGhostControl();
         }
         return g_instance;
      }
      
      public function get dic() : Dictionary
      {
         return m_dic;
      }
      
      public function get curItemNum() : int
      {
         return m_curItemNum;
      }
      
      public function set curItemNum(param1:int) : void
      {
         m_curItemNum = param1;
      }
      
      public function get maxItemNum() : int
      {
         return m_maxItemNum;
      }
      
      public function set maxItemNum(param1:int) : void
      {
         m_maxItemNum = param1;
      }
      
      public function get emptyGrids() : int
      {
         return m_maxItemNum - m_curItemNum;
      }
      
      public function addItem(param1:int, param2:WeaponGhostData) : void
      {
         m_dic[param1] = param2;
         culWeaponGhostNum();
      }
      
      public function delProp(param1:int) : void
      {
         delete this.m_dic[param1];
         culWeaponGhostNum();
      }
      
      public function getProp(param1:int) : WeaponGhostData
      {
         return m_dic[param1];
      }
      
      public function clearAllStation() : void
      {
         for(var _loc1_:String in m_dic)
         {
            delete m_dic[_loc1_];
         }
         culWeaponGhostNum();
      }
      
      public function getPropByIdExcpet(param1:int, param2:int, param3:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:int = 10;
         var _loc5_:int = -1;
         for(var _loc7_:String in m_dic)
         {
            _loc6_ = int(_loc7_);
            if(param1 != _loc6_)
            {
               if(m_dic[_loc6_].level < 10)
               {
                  if(param3 != 0)
                  {
                     if(m_dic[_loc6_].soulId != param3 && m_dic[_loc6_].soulId != 0)
                     {
                        continue;
                     }
                  }
                  else if(m_dic[_loc6_].soulId != 0)
                  {
                     continue;
                  }
                  if(m_dic[_loc6_].id == param2)
                  {
                     if(_loc4_ > m_dic[_loc6_].level)
                     {
                        _loc5_ = _loc6_;
                        _loc4_ = int(m_dic[_loc6_].level);
                     }
                  }
               }
            }
         }
         return _loc5_;
      }
      
      private function clearAllNum() : void
      {
         for(var _loc1_:String in m_weaponGodstNum)
         {
            delete m_weaponGodstNum[_loc1_];
         }
      }
      
      private function culWeaponGhostNum() : void
      {
         clearAllNum();
         for each(var _loc1_:WeaponGhostData in m_dic)
         {
            if(_loc1_.level < 10)
            {
               addItemNum(_loc1_.id,_loc1_.soulId);
            }
         }
      }
      
      private function addItemNum(param1:int, param2:int) : void
      {
         var _loc3_:Dictionary = null;
         var _loc4_:int = 0;
         if(m_weaponGodstNum.hasOwnProperty(param1))
         {
            _loc3_ = m_weaponGodstNum[param1];
            if(_loc3_.hasOwnProperty(param2))
            {
               _loc4_ = int(_loc3_[param2]);
               _loc4_ = _loc4_ + 1;
               _loc3_[param2] = _loc4_;
            }
            else
            {
               _loc3_[param2] = 1;
            }
         }
         else
         {
            m_weaponGodstNum[param1] = new Dictionary();
            m_weaponGodstNum[param1][param2] = 1;
         }
      }
      
      public function getGhostNumById(param1:int, param2:int) : int
      {
         var _loc3_:Dictionary = null;
         var _loc4_:int = 0;
         if(m_weaponGodstNum.hasOwnProperty(param1))
         {
            _loc3_ = m_weaponGodstNum[param1];
            _loc4_ = 0;
            if(param2 == 0)
            {
               return int(_loc3_[0]);
            }
            return int(int(_loc3_[0]) + int(_loc3_[param2]));
         }
         return 0;
      }
   }
}

