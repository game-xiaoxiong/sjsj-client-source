package data.equip
{
   import control.data.SynthModel;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   
   public class ItemGroup
   {
      
      public var propData:PropBaseData;
      
      private var m_itemArr:Array;
      
      private var m_needNum:int;
      
      private var m_hasNum:int;
      
      public function ItemGroup()
      {
         super();
      }
      
      public function set data(param1:String) : void
      {
         var _loc2_:Array = param1.split(",");
         this.propData = SynthModel.getInstance().m_propList.getProp(_loc2_[0]);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length - 1)
         {
            this.addItem(_loc2_[_loc3_]);
            _loc3_++;
         }
         this.m_needNum = _loc2_[_loc2_.length - 1];
      }
      
      public function updateItemNum(param1:Dictionary) : void
      {
         var _loc2_:int = 0;
         this.propData.curHeapNum = 0;
         for each(_loc2_ in this.m_itemArr)
         {
            if(Boolean(param1[_loc2_]))
            {
               this.propData.curHeapNum += param1[_loc2_];
            }
         }
         this.m_hasNum = this.propData.curHeapNum;
      }
      
      public function addItem(param1:int) : void
      {
         if(!this.m_itemArr)
         {
            this.m_itemArr = new Array();
         }
         this.m_itemArr.push(param1);
      }
      
      public function get itemArr() : Array
      {
         return this.m_itemArr;
      }
      
      public function set needNum(param1:int) : void
      {
         this.m_needNum = param1;
      }
      
      public function get needNum() : int
      {
         return this.m_needNum;
      }
      
      public function get groupNum() : int
      {
         return int(this.m_hasNum / this.m_needNum);
      }
   }
}

