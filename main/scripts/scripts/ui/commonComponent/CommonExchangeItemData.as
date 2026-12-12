package ui.commonComponent
{
   import data.propData.PropBaseData;
   
   public class CommonExchangeItemData
   {
      
      private var m_dataFrom:String;
      
      protected var m_id:int;
      
      protected var m_propVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      protected var m_isOnce:Boolean;
      
      protected var m_resNum:int;
      
      protected var m_resType:int;
      
      protected var m_itemName:String;
      
      protected var m_prop:PropBaseData;
      
      protected var m_exchMax:int;
      
      protected var m_startTime:int;
      
      protected var m_endTime:Number;
      
      public function CommonExchangeItemData()
      {
         super();
      }
      
      protected function abs_creatFromCfg(param1:Object) : void
      {
      }
      
      public function get prop() : PropBaseData
      {
         if(m_prop)
         {
            return m_prop;
         }
         return m_propVec[0];
      }
      
      public function get itemName() : String
      {
         return this.prop.name;
      }
      
      public function set itemName(param1:String) : void
      {
         m_itemName = param1;
      }
      
      public function get resType() : int
      {
         return m_resType;
      }
      
      public function set resType(param1:int) : void
      {
         m_resType = param1;
      }
      
      public function get resNum() : int
      {
         return m_resNum;
      }
      
      public function set resNum(param1:int) : void
      {
         m_resNum = param1;
      }
      
      public function get isOnce() : Boolean
      {
         return m_isOnce;
      }
      
      public function set isOnce(param1:Boolean) : void
      {
         m_isOnce = param1;
      }
      
      public function get propVec() : Vector.<PropBaseData>
      {
         return m_propVec;
      }
      
      public function set propVec(param1:Vector.<PropBaseData>) : void
      {
         m_propVec = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
      
      public function get exchMax() : int
      {
         return m_exchMax;
      }
      
      public function set exchMax(param1:int) : void
      {
         m_exchMax = param1;
      }
      
      public function get dataFrom() : String
      {
         return m_dataFrom;
      }
      
      public function set dataFrom(param1:String) : void
      {
         m_dataFrom = param1;
      }
      
      public function get startTime() : int
      {
         return m_startTime;
      }
      
      public function set startTime(param1:int) : void
      {
         m_startTime = param1;
      }
      
      public function get endTime() : Number
      {
         return m_endTime;
      }
      
      public function set endTime(param1:Number) : void
      {
         m_endTime = param1;
      }
   }
}

