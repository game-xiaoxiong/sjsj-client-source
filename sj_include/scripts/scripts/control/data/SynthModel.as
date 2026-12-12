package control.data
{
   import cfg.Global;
   import data.GameData;
   import data.equip.SynthList;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import data.propData.PropList;
   import flash.utils.Dictionary;
   
   public class SynthModel
   {
      
      private static var m_instance:SynthModel;
      
      private var m_synthArr:Array;
      
      public var m_propList:PropList;
      
      public var m_backpackMap:Dictionary;
      
      public var m_allItemNum:Dictionary;
      
      public function SynthModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : SynthModel
      {
         if(!m_instance)
         {
            m_instance = new SynthModel();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_synthArr = new Array();
         this.m_propList = NewPropDataList.g_propList;
         this.m_backpackMap = DataBackpackMrg.m_backpackMap;
         this.parseToSynth();
      }
      
      private function parseToSynth() : void
      {
         var _loc3_:XML = null;
         var _loc4_:SynthList = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propEquipSynth");
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new SynthList();
            _loc6_ = _loc3_.@ToItemList;
            _loc7_ = _loc6_.split(",");
            _loc5_ = int(_loc7_[0]);
            _loc4_.target = this.m_propList.getProp(_loc5_);
            _loc4_.heapNum = _loc7_[_loc7_.length - 1];
            _loc4_.ruleId = _loc3_.@RuleId;
            _loc4_.price = _loc3_.@Price;
            _loc4_.stuff = _loc3_.@FromItemList;
            this.m_synthArr.push(_loc4_);
         }
      }
      
      public function get synthItemArr() : Array
      {
         if(!this.m_synthArr)
         {
            this.init();
         }
         return this.m_synthArr;
      }
      
      public function updateStuffNum() : void
      {
         var _loc1_:SynthList = null;
         this.updateAllItemNum();
         for each(_loc1_ in this.m_synthArr)
         {
            _loc1_.updateStuff(this.m_allItemNum);
         }
      }
      
      private function updateAllItemNum() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc2_:String = null;
         this.m_allItemNum = new Dictionary();
         for each(_loc2_ in this.m_backpackMap)
         {
            _loc1_ = GameData.g_goodsList.getItem(_loc2_);
            if(Boolean(this.m_allItemNum[_loc1_.itemId]))
            {
               this.m_allItemNum[_loc1_.itemId] += this.m_allItemNum[_loc1_.itemId] + _loc1_.curHeapNum;
            }
            else
            {
               this.m_allItemNum[_loc1_.itemId] = _loc1_.curHeapNum;
            }
         }
      }
   }
}

