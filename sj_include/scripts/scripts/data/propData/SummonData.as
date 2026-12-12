package data.propData
{
   import flash.geom.Point;
   
   public class SummonData
   {
      
      private static var m_summonParamArr:Array;
      
      private static var m_monsterArr:Array;
      
      public function SummonData()
      {
         super();
      }
      
      public static function setSummonArray(param1:int, param2:String) : void
      {
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc3_:Array = param2.split(";");
         var _loc4_:Vector.<Point> = new Vector.<Point>();
         var _loc5_:int = 1;
         while(_loc5_ < _loc3_.length)
         {
            _loc8_ = String(_loc3_[_loc5_]).split(",");
            _loc4_.push(new Point(int(_loc8_[0]),int(_loc8_[1])));
            _loc5_++;
         }
         var _loc6_:Array = String(_loc3_[0]).split(",");
         if(!m_monsterArr)
         {
            m_monsterArr = [];
         }
         for each(_loc7_ in _loc6_)
         {
            m_monsterArr[int(_loc7_)] = param1;
         }
         if(!m_summonParamArr)
         {
            m_summonParamArr = [];
         }
         m_summonParamArr[param1] = _loc4_;
      }
      
      public static function getSummonParam(param1:int) : Vector.<Point>
      {
         if(Boolean(m_summonParamArr))
         {
            return m_summonParamArr[param1];
         }
         return null;
      }
      
      public static function isSummonMonster(param1:int) : Boolean
      {
         if(!m_monsterArr || !m_monsterArr[param1])
         {
            return false;
         }
         return true;
      }
   }
}

