package func.orbment
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class OrbmentConfig
   {
      
      public static const NEW_ITEM:int = 1;
      
      public static const OLD_ITEM:int = 2;
      
      private static var g_instance:OrbmentConfig;
      
      private var m_synthOrigionArr:Array;
      
      private var m_synthArr:Array;
      
      private var m_synthLv1Arr:Array;
      
      private var m_synthTargetArr:Array;
      
      private var m_stoneRecordArr:Array;
      
      private var m_stoneArr:Array;
      
      private var m_toBeCheckedStoneArr:Array;
      
      public function OrbmentConfig()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentConfig是单例");
         }
         m_stoneRecordArr = [];
         m_toBeCheckedStoneArr = [];
      }
      
      public static function getInstance() : OrbmentConfig
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentConfig();
         }
         return g_instance;
      }
      
      private function initSynthArr(param1:Boolean = true) : void
      {
         var _loc5_:Object = null;
         var _loc2_:OneOrbmentSynth = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentSynth");
         this.m_synthOrigionArr = [];
         this.m_synthLv1Arr = [];
         _loc4_ = 0;
         while(_loc4_ <= 7)
         {
            m_synthLv1Arr[_loc4_] = [];
            _loc4_++;
         }
         m_synthTargetArr = [];
         for each(_loc5_ in _loc3_)
         {
            if(_loc5_ && !(_loc5_ is String))
            {
               _loc2_ = new OneOrbmentSynth(_loc5_);
               m_synthOrigionArr[_loc2_.id - 1] = _loc2_;
               _loc6_ = int(_loc2_.stone[0].id);
               if(_loc6_ % 10 == 1)
               {
                  m_synthLv1Arr[0].push(_loc2_);
                  if(_loc6_ / 1000 >= 0)
                  {
                     m_synthLv1Arr[int(_loc6_ / 1000)].push(_loc2_);
                  }
               }
               m_synthTargetArr[_loc6_] = _loc2_;
            }
         }
         if(param1)
         {
            this.recheckSynthArr();
         }
      }
      
      private function initStone() : void
      {
         var _loc3_:Object = null;
         var _loc1_:OneOrbmentStone = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentStone");
         this.m_stoneArr = [];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new OneOrbmentStone(_loc3_);
               this.m_stoneArr[_loc1_.id] = _loc1_;
            }
         }
      }
      
      public function getLv1SynthLengthByType(param1:int) : int
      {
         if(!this.m_synthLv1Arr)
         {
            this.initSynthArr();
         }
         if(m_synthLv1Arr[param1])
         {
            return m_synthLv1Arr[param1].length;
         }
         return 0;
      }
      
      public function getLv1SynthById(param1:int, param2:int) : OneOrbmentSynth
      {
         if(!this.m_synthLv1Arr)
         {
            this.initSynthArr();
         }
         if(m_synthLv1Arr[param2] && param1 >= 0 && param1 < m_synthLv1Arr[param2].length)
         {
            return m_synthLv1Arr[param2][param1];
         }
         return null;
      }
      
      public function getOrbmentSynthLength(param1:int) : int
      {
         if(!this.m_synthArr)
         {
            this.initSynthArr();
         }
         if(this.m_synthArr[param1])
         {
            return (this.m_synthArr[param1] as Array).length;
         }
         return 0;
      }
      
      public function getOrbmentSynthById(param1:int) : OneOrbmentSynth
      {
         if(!this.m_synthOrigionArr)
         {
            this.initSynthArr();
         }
         if(param1 >= 0 && param1 <= m_synthOrigionArr.length)
         {
            return this.m_synthOrigionArr[param1 - 1];
         }
         return null;
      }
      
      public function getOrbmentSynthByIndex(param1:int, param2:int) : OneOrbmentSynth
      {
         if(!this.m_synthArr)
         {
            this.initSynthArr();
         }
         if(param2 >= 0 && param2 < m_synthArr.length)
         {
            return this.m_synthArr[param2][param1];
         }
         return null;
      }
      
      public function getStoneById(param1:int) : OneOrbmentStone
      {
         if(!this.m_stoneArr)
         {
            this.initStone();
         }
         return this.m_stoneArr[param1];
      }
      
      public function getOldStone(param1:int) : void
      {
         if(this.m_stoneRecordArr[param1] != 2)
         {
            this.m_stoneRecordArr[param1] = 2;
            m_toBeCheckedStoneArr[param1] = true;
         }
      }
      
      public function getNewStone(param1:int) : void
      {
         if(this.m_stoneRecordArr[param1] && this.m_stoneRecordArr[param1] > 0)
         {
            return;
         }
         this.m_stoneRecordArr[param1] = 1;
         m_toBeCheckedStoneArr[param1] = true;
      }
      
      public function recheckSynthArr() : void
      {
         var _loc1_:OneOrbmentSynth = null;
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc6_:PropBaseData = null;
         var _loc8_:OneOrbmentStone = null;
         if(!this.m_synthOrigionArr)
         {
            this.initSynthArr(false);
         }
         if(m_toBeCheckedStoneArr.length == 0 && this.m_synthArr != null)
         {
            return;
         }
         var _loc5_:Boolean = false;
         if(!this.m_synthArr)
         {
            this.m_synthArr = [];
            _loc5_ = true;
         }
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            if(!this.m_synthArr[_loc3_])
            {
               this.m_synthArr[_loc3_] = [];
            }
            _loc3_++;
         }
         for each(_loc1_ in this.m_synthOrigionArr)
         {
            _loc4_ = true;
            _loc7_ = false;
            for each(_loc2_ in _loc1_.sepithCost)
            {
               if(m_toBeCheckedStoneArr[_loc2_.id])
               {
                  _loc5_ = true;
               }
               if(_loc5_)
               {
                  _loc6_ = GameData.g_propList.getProp(_loc2_.id);
                  if(!_loc6_)
                  {
                     _loc4_ = false;
                  }
                  if(_loc6_.ItemKind2 == 41)
                  {
                     if(!this.m_stoneRecordArr[_loc2_.id] || this.m_stoneRecordArr[_loc2_.id] <= 0)
                     {
                        _loc4_ = false;
                     }
                     if(this.m_stoneRecordArr[_loc2_.id] == 1)
                     {
                        _loc7_ = true;
                     }
                     else
                     {
                        _loc7_ = false;
                     }
                  }
               }
            }
            if(_loc4_ && _loc5_)
            {
               if((m_synthArr[0] as Array).indexOf(_loc1_) == -1)
               {
                  m_synthArr[0].push(_loc1_);
                  _loc1_.isNew = _loc7_;
               }
               _loc8_ = this.getStoneById(_loc1_.stone[0].id);
               if(_loc8_)
               {
                  if((m_synthArr[_loc8_.color] as Array).indexOf(_loc1_) == -1)
                  {
                     (m_synthArr[_loc8_.color] as Array).push(_loc1_);
                  }
               }
            }
         }
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            (this.m_synthArr[_loc3_] as Array).sortOn("id",16);
            _loc3_++;
         }
         m_toBeCheckedStoneArr = [];
      }
      
      public function getSynthDataByTargetId(param1:int) : OneOrbmentSynth
      {
         if(!this.m_synthTargetArr)
         {
            this.initSynthArr();
         }
         return this.m_synthTargetArr[param1];
      }
   }
}

