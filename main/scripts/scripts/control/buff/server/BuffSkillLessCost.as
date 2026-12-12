package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuffSkillLessCost;
   import data.BuffData;
   
   public class BuffSkillLessCost extends AbsBuff implements IBuffSkillLessCost
   {
      
      private var m_lessCostArr:Array;
      
      public function BuffSkillLessCost(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setEffectAction();
         setStroke();
         effectSelf();
      }
      
      private function effectSelf() : void
      {
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         m_lessCostArr = [];
         for each(var _loc2_:String in m_data.values)
         {
            _loc3_ = _loc2_.split(",");
            _loc1_ = explainAttrToIndex(_loc3_[0],m_data.id);
            if(_loc1_ >= 0)
            {
               m_lessCostArr[_loc1_] = Number(_loc3_[1]);
            }
         }
      }
      
      private function explainAttrToIndex(param1:String, param2:int) : int
      {
         if(param2 == 28000101 || param2 == 28000102)
         {
            return 3;
         }
         switch(param1)
         {
            case "MP":
               return 0;
            case "CD":
               return 1;
            case "AMP":
               return 2;
            default:
               return -1;
         }
      }
      
      public function get skillLessCost() : Array
      {
         return m_lessCostArr;
      }
      
      override protected function onComplete() : void
      {
      }
      
      override public function destroy() : void
      {
         onComplete();
         super.destroy();
      }
   }
}

