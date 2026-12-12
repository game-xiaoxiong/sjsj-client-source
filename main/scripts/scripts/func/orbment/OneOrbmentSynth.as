package func.orbment
{
   import control.MoneyControl;
   
   public class OneOrbmentSynth
   {
      
      private var m_id:int;
      
      private var m_sepithCost:Array;
      
      private var m_moneyCost:Array;
      
      private var m_stone:Array;
      
      private var m_isNew:Boolean = true;
      
      private var m_decomposeList:Array;
      
      public function OneOrbmentSynth(param1:Object)
      {
         var _loc6_:String = null;
         var _loc5_:Array = null;
         super();
         this.m_id = param1.ID;
         var _loc3_:Array = String(param1.MoneyCost).split(";");
         this.m_moneyCost = [];
         for each(_loc6_ in _loc3_)
         {
            _loc5_ = _loc6_.split(",");
            this.m_moneyCost.push({
               "id":int(_loc5_[0]),
               "count":int(_loc5_[1])
            });
         }
         var _loc2_:Array = String(param1.SepithCost).split(";");
         this.m_sepithCost = [];
         for each(_loc6_ in _loc2_)
         {
            _loc5_ = _loc6_.split(",");
            this.m_sepithCost.push({
               "id":int(_loc5_[0]),
               "count":int(_loc5_[1])
            });
         }
         var _loc7_:Array = String(param1.Stone).split(";");
         this.m_stone = [];
         for each(_loc6_ in _loc7_)
         {
            _loc5_ = _loc6_.split(",");
            this.m_stone.push({
               "id":int(_loc5_[0]),
               "count":int(_loc5_[1])
            });
         }
         var _loc4_:Array = String(param1.DecomposeList).split(";");
         this.m_decomposeList = [];
         for each(_loc6_ in _loc4_)
         {
            _loc5_ = _loc6_.split(",");
            this.m_decomposeList.push({
               "id":int(_loc5_[0]),
               "count":int(_loc5_[1])
            });
         }
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get sepithCost() : Array
      {
         return this.m_sepithCost;
      }
      
      public function get moneyCost() : Array
      {
         return this.m_moneyCost;
      }
      
      public function get stone() : Array
      {
         return this.m_stone;
      }
      
      public function checkCanSynth() : int
      {
         var _loc1_:Object = null;
         for each(_loc1_ in this.m_sepithCost)
         {
            if(OrbmentModule.getInstance().getItemNum(_loc1_.id) < _loc1_.count)
            {
               return 1;
            }
         }
         for each(_loc1_ in this.m_moneyCost)
         {
            if(_loc1_.id == 2)
            {
               if(MoneyControl.getInstance().getMoneyByType(2) + MoneyControl.getInstance().getMoneyByType(1) < _loc1_.count)
               {
                  return 2;
               }
            }
            else if(MoneyControl.getInstance().getMoneyByType(_loc1_.id) < _loc1_.count)
            {
               return 2;
            }
         }
         return 0;
      }
      
      public function get isNew() : Boolean
      {
         return m_isNew;
      }
      
      public function set isNew(param1:Boolean) : void
      {
         if(this.m_isNew)
         {
            m_isNew = param1;
         }
      }
      
      public function get decomposeList() : Array
      {
         return this.m_decomposeList;
      }
   }
}

