package data.propData
{
   import data.IroleData;
   
   public class ChatGoods
   {
      
      public var type:int;
      
      public var num:int = 0;
      
      public var contains:Array = new Array();
      
      public function ChatGoods()
      {
         super();
      }
      
      public function putPlayer(param1:int, param2:IroleData) : void
      {
         this.putParams(1,param1,param2.id,0,param2.name);
      }
      
      public function putBackPackItem(param1:int, param2:PropBaseData) : void
      {
         this.putParams(2,param1,param2.index,param2.itemId);
      }
      
      public function putSoulBall(param1:int, param2:int) : void
      {
         this.putParams(3,param1,param2);
      }
      
      public function putFashion(param1:int, param2:int) : void
      {
         this.putParams(5,param1,param2);
      }
      
      public function putUsedItem(param1:int, param2:int) : void
      {
         this.putParams(6,param1,param2);
      }
      
      public function putStr(param1:int, param2:String) : void
      {
         this.putParams(7,param1,0,0,param2);
      }
      
      public function putParams(param1:int, param2:int, param3:int = 0, param4:int = 0, param5:String = "") : void
      {
         var _loc6_:ChatItemData = null;
         var _loc7_:ParameterData = new ParameterData();
         _loc7_.pCount = param2;
         _loc7_.pName = param5;
         _loc7_.parameter1 = param3;
         _loc7_.parameter2 = param4;
         var _loc8_:Boolean = false;
         for each(_loc6_ in this.contains)
         {
            if(_loc6_.m_type == param1)
            {
               _loc8_ = true;
               break;
            }
         }
         if(!_loc8_)
         {
            _loc6_ = new ChatItemData();
            _loc6_.m_type = param1;
            ++this.num;
            this.contains.push(_loc6_);
         }
         _loc6_.puts(_loc7_);
      }
      
      public function getDataType(param1:int) : int
      {
         if(!this.contains[param1])
         {
            return 0;
         }
         var _loc2_:ChatItemData = this.contains[param1] as ChatItemData;
         return _loc2_.m_type;
      }
      
      public function getDataNum(param1:int) : int
      {
         if(!this.contains[param1])
         {
            return 0;
         }
         var _loc2_:ChatItemData = this.contains[param1] as ChatItemData;
         return _loc2_.m_num;
      }
      
      public function getDataParam(param1:int, param2:int) : Array
      {
         var _loc5_:Array = null;
         if(!this.contains[param1])
         {
            return null;
         }
         var _loc3_:ChatItemData = this.contains[param1] as ChatItemData;
         var _loc4_:ParameterData = _loc3_.m_contains[param2] as ParameterData;
         if(!_loc4_)
         {
            return null;
         }
         switch(_loc3_.m_type)
         {
            case 1:
               _loc5_ = [_loc4_.pCount,_loc4_.parameter1,_loc4_.pName];
               break;
            case 2:
               _loc5_ = [_loc4_.pCount,_loc4_.parameter1,_loc4_.parameter2];
               break;
            case 3:
               _loc5_ = [_loc4_.pCount,_loc4_.parameter1];
               break;
            case 4:
               _loc5_ = [_loc4_.pCount,_loc4_.parameter1,_loc4_.parameter2];
               break;
            case 5:
               _loc5_ = [_loc4_.pCount,_loc4_.parameter1];
               break;
            case 6:
               _loc5_ = [_loc4_.pCount,_loc4_.parameter1];
               break;
            case 7:
               _loc5_ = [_loc4_.pCount,_loc4_.pName];
         }
         return _loc5_;
      }
   }
}

