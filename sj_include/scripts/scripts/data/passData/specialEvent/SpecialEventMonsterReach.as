package data.passData.specialEvent
{
   import data.passData.PassData;
   import flash.geom.Point;
   
   public class SpecialEventMonsterReach implements IPassSpecialEventData
   {
      
      private var m_waveArr:Array;
      
      private var m_monsterCount:int;
      
      private var m_transPortVec:Vector.<Point>;
      
      private var m_strDes:String = "";
      
      public function SpecialEventMonsterReach(param1:int, param2:Vector.<Point>, param3:String)
      {
         super();
         this.m_monsterCount = param1;
         this.m_transPortVec = param2;
         this.m_strDes = param3;
      }
      
      public function get monsterCount() : int
      {
         return this.m_monsterCount;
      }
      
      public function get PointVec() : Vector.<Point>
      {
         return this.m_transPortVec;
      }
      
      public function receiveParam(param1:Array) : void
      {
         this.m_waveArr = [];
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(Boolean(param1[_loc2_]))
            {
               this.m_waveArr[_loc2_] = new OneWaveOfMonsterReach();
               (this.m_waveArr[_loc2_] as OneWaveOfMonsterReach).monsterVec = param1[_loc2_];
            }
            _loc2_++;
         }
      }
      
      public function get type() : int
      {
         return PassData.SPECIAL_EVENT_PREVENT_MONSTER;
      }
      
      public function get strDes() : String
      {
         return this.m_strDes;
      }
   }
}

