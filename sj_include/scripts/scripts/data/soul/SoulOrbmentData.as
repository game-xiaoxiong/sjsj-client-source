package data.soul
{
   import data.propData.PropBaseData;
   
   public class SoulOrbmentData
   {
      
      public var ball:PropBaseData;
      
      private var m_orbmentSlotList:Array;
      
      private var m_hasGetOrbmentInfo:Boolean;
      
      private var m_hasCalculateLine:Boolean;
      
      private var m_lineCountArr:Array;
      
      private var m_lineItemArr:Array;
      
      private var m_hasCalculateLineItem:Boolean;
      
      private var m_orbmentSkill:int;
      
      private var m_backUpOrbmentSlotList:Array;
      
      private var m_backUpOrbmentSkill:int;
      
      private var m_hasBackUp:Boolean;
      
      public function SoulOrbmentData(param1:PropBaseData)
      {
         super();
         this.ball = param1;
      }
      
      public function get hasGetOrbmentInfo() : Boolean
      {
         return this.m_hasGetOrbmentInfo;
      }
      
      public function get hasCalculateLine() : Boolean
      {
         return this.m_hasCalculateLine;
      }
      
      public function getOrbmentInfo(param1:Array, param2:int) : void
      {
         this.m_hasGetOrbmentInfo = true;
         this.m_orbmentSlotList = param1;
         this.m_hasCalculateLine = false;
         this.m_lineItemArr = null;
         this.m_hasCalculateLineItem = false;
         this.m_lineCountArr = [];
         this.m_hasBackUp = false;
         this.orbmentSkill = param2;
      }
      
      public function receiveOrbmentSlotItem(param1:int, param2:int) : void
      {
         if(!this.m_hasGetOrbmentInfo)
         {
            return;
         }
         var _loc3_:Object = this.m_orbmentSlotList[param1];
         if(Boolean(_loc3_))
         {
            _loc3_.item = param2;
         }
         this.m_hasCalculateLine = false;
         this.m_lineItemArr = null;
         this.m_hasCalculateLineItem = false;
         this.m_lineCountArr = [];
      }
      
      public function get orbmentSlotList() : Array
      {
         return this.m_orbmentSlotList;
      }
      
      public function get lineCountArr() : Array
      {
         return this.m_lineCountArr;
      }
      
      public function getLineCountArr(param1:Array) : void
      {
         this.m_lineCountArr = param1;
         this.m_hasCalculateLine = true;
      }
      
      public function getSlotLevel(param1:int) : int
      {
         if(Boolean(this.m_orbmentSlotList))
         {
            if(Boolean(this.m_orbmentSlotList[param1]))
            {
               return this.m_orbmentSlotList[param1].level;
            }
         }
         return 0;
      }
      
      public function getLineItemArr() : Array
      {
         return this.m_lineItemArr;
      }
      
      public function get hasCalculateLineItem() : Boolean
      {
         return this.m_hasCalculateLineItem;
      }
      
      public function setLineItemArr(param1:Array) : void
      {
         this.m_hasCalculateLineItem = true;
         this.m_lineItemArr = param1;
      }
      
      public function get orbmentSkill() : int
      {
         return this.m_orbmentSkill;
      }
      
      public function set orbmentSkill(param1:int) : void
      {
         this.m_orbmentSkill = param1;
         this.ball.soulBallSkillArr[4] = param1;
      }
      
      public function backUpInfo() : void
      {
         if(!this.m_hasGetOrbmentInfo)
         {
            return;
         }
         if(this.m_hasBackUp)
         {
            return;
         }
         this.m_hasBackUp = true;
         this.m_backUpOrbmentSlotList = [];
         var _loc1_:int = 1;
         while(_loc1_ <= 7)
         {
            if(Boolean(this.m_orbmentSlotList[_loc1_]))
            {
               this.m_backUpOrbmentSlotList[_loc1_] = {
                  "level":this.m_orbmentSlotList[_loc1_].level,
                  "item":this.m_orbmentSlotList[_loc1_].item
               };
            }
            _loc1_++;
         }
         this.m_backUpOrbmentSkill = this.m_orbmentSkill;
      }
      
      public function get hasBackUp() : Boolean
      {
         return this.m_hasBackUp;
      }
      
      public function recover() : void
      {
         if(Boolean(this.m_backUpOrbmentSlotList))
         {
            this.getOrbmentInfo(this.m_backUpOrbmentSlotList,this.m_backUpOrbmentSkill);
            this.m_backUpOrbmentSlotList = null;
            this.m_backUpOrbmentSkill = 0;
         }
      }
      
      public function getSaveArr() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         if(!this.m_hasGetOrbmentInfo || !this.m_hasBackUp)
         {
            return null;
         }
         var _loc1_:Array = [];
         var _loc2_:int = 1;
         while(_loc2_ <= 7)
         {
            _loc3_ = this.m_backUpOrbmentSlotList[_loc2_];
            _loc4_ = this.m_orbmentSlotList[_loc2_];
            if(Boolean(_loc3_) && Boolean(_loc4_))
            {
               if(_loc3_.item != _loc4_.item)
               {
                  _loc1_.push({
                     "slot":_loc2_ + this.ball.itemId * 10,
                     "item":_loc4_.item
                  });
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function checkNeedToSave() : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         if(!this.m_hasGetOrbmentInfo || !this.m_hasBackUp)
         {
            return false;
         }
         if(this.m_orbmentSkill != this.m_backUpOrbmentSkill)
         {
            return true;
         }
         var _loc1_:int = 1;
         while(_loc1_ <= 7)
         {
            _loc2_ = this.m_backUpOrbmentSlotList[_loc1_];
            _loc3_ = this.m_orbmentSlotList[_loc1_];
            if(Boolean(_loc2_) && Boolean(_loc3_))
            {
               if(_loc2_.item != _loc3_.item)
               {
                  return true;
               }
            }
            _loc1_++;
         }
         return false;
      }
      
      public function get backUpOrbmentSkill() : int
      {
         return this.m_backUpOrbmentSkill;
      }
   }
}

