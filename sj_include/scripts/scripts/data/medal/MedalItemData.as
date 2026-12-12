package data.medal
{
   import data.AbsIconData;
   
   public class MedalItemData extends AbsIconData
   {
      
      public var type:int;
      
      public var level:int;
      
      public var point:int;
      
      public var desc:String;
      
      public var award:String;
      
      public var state:int;
      
      public var isSelected:Boolean;
      
      public var nowPoint:int;
      
      public var nexPoint:int;
      
      public var finish:int;
      
      public function MedalItemData()
      {
         super();
      }
      
      public function clone() : MedalItemData
      {
         var _loc1_:MedalItemData = null;
         _loc1_ = new MedalItemData();
         _loc1_.type = this.type;
         _loc1_.level = this.level;
         _loc1_.point = this.point;
         _loc1_.desc = this.desc;
         _loc1_.award = this.award;
         _loc1_.state = this.state;
         _loc1_.isSelected = this.isSelected;
         _loc1_.nowPoint = this.nowPoint;
         _loc1_.nexPoint = this.nexPoint;
         _loc1_.finish = this.finish;
         _loc1_.id = this.id;
         _loc1_.name = this.name;
         _loc1_.icon = this.icon;
         _loc1_.colorType = this.colorType;
         _loc1_.father = this.father;
         _loc1_.move = this.move;
         _loc1_.quality = this.quality;
         return _loc1_;
      }
   }
}

