package ui.soul.soulInfo.weaponAwake
{
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import data.weaponSystem.WeaponStarUpConfigData;
   import data.weaponSystem.WeaponStarUpConfigDataItem;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class AttrBallGridGroup extends EventDispatcher
   {
      
      private var m_gridVec:Vector.<AttrBallGrid>;
      
      private var m_activeIndex:int;
      
      private var m_activeProp:PropBaseData;
      
      public function AttrBallGridGroup()
      {
         super();
         m_gridVec = new Vector.<AttrBallGrid>();
      }
      
      public function get activeProp() : PropBaseData
      {
         return m_activeProp;
      }
      
      public function get activeIndex() : int
      {
         return m_activeIndex;
      }
      
      public function push(param1:AttrBallGrid) : void
      {
         param1.addEventListener("GRID_OVER",onLightOne);
         param1.addEventListener("GRID_CLICK",onClickOne);
         m_gridVec.push(param1);
      }
      
      private function onClickOne(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:AttrBallGrid = param1.currentTarget as AttrBallGrid;
         _loc3_ = 0;
         while(_loc3_ < m_gridVec.length)
         {
            if(m_gridVec[_loc3_] == _loc2_)
            {
               m_activeIndex = _loc3_;
               dispatchEvent(new Event("CLICK_ONE"));
               m_activeProp = m_gridVec[_loc3_].prop;
            }
            _loc3_++;
         }
      }
      
      public function update(param1:SoulSlotData) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = param1.ball.awakeLevel + 1;
         if(_loc3_ > 5)
         {
            _loc3_ = 5;
         }
         var _loc2_:WeaponStarUpConfigDataItem = WeaponStarUpConfigData.getInstance().getDataByStarLevel(param1.itemId,_loc3_);
         if(_loc2_ == null)
         {
            return;
         }
         m_activeProp = _loc2_.upRuleVec[0];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.upRuleVec.length)
         {
            m_gridVec[_loc4_].prop = _loc2_.upRuleVec[_loc4_];
            if(param1.ball.awakeBallList && param1.ball.awakeBallList[_loc4_ + 1] == _loc2_.upRuleVec[_loc4_].itemId || param1.ball.awakeLevel >= 5)
            {
               m_gridVec[_loc4_].enableGrid(true);
            }
            else
            {
               m_gridVec[_loc4_].enableGrid(false);
            }
            _loc4_++;
         }
         var _loc6_:Dictionary = param1.ball.awakeBallList;
         if(_loc6_[m_activeIndex + 1] && _loc6_[m_activeIndex + 1] > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < 3)
            {
               if(_loc6_[_loc5_ + 1] == null || _loc6_[_loc5_ + 1] == 0)
               {
                  lightOne(_loc5_);
                  break;
               }
               _loc5_++;
            }
         }
      }
      
      private function onLightOne(param1:Event) : void
      {
         var _loc2_:int = m_gridVec.indexOf(param1.currentTarget as AttrBallGrid);
         lightOne(_loc2_);
      }
      
      private function lightOne(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_gridVec.length)
         {
            if(_loc2_ == param1)
            {
               m_activeIndex = _loc2_;
               dispatchEvent(new Event("ACTIVE_ONE"));
               m_gridVec[_loc2_].light();
               m_activeProp = m_gridVec[_loc2_].prop;
            }
            else
            {
               m_gridVec[_loc2_].extinguish();
            }
            _loc2_++;
         }
      }
   }
}

