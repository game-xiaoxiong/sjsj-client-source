package func.theRevenant.help
{
   import data.AbsIconData;
   
   public class TheRevenantItemData extends AbsIconData
   {
      
      public var bossId:int;
      
      public var playerName:String;
      
      public var dmg:int;
      
      public var runTime:int;
      
      public var score:int;
      
      public var state:int;
      
      public function TheRevenantItemData()
      {
         super();
      }
      
      public function clone() : TheRevenantItemData
      {
         var _loc1_:TheRevenantItemData = new TheRevenantItemData();
         _loc1_.bossId = this.bossId;
         _loc1_.playerName = this.playerName;
         _loc1_.dmg = this.dmg;
         _loc1_.runTime = this.runTime;
         _loc1_.score = this.score;
         _loc1_.state = this.state;
         return TheRevenantItemData;
      }
   }
}

