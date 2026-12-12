package newFunc.newPlayerSave2.scroll
{
   import data.AbsIconData;
   
   public class NPSLvData extends AbsIconData
   {
      
      public var Id:int;
      
      public var state1:int;
      
      public var state2:int;
      
      public function NPSLvData()
      {
         super();
      }
      
      public function clone() : NPSLvData
      {
         var _loc1_:NPSLvData = new NPSLvData();
         _loc1_.Id = this.Id;
         _loc1_.state1 = this.state1;
         _loc1_.state2 = this.state2;
         return _loc1_;
      }
   }
}

