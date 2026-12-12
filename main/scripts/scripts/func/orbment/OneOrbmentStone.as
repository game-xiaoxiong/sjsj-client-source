package func.orbment
{
   import data.GameData;
   import data.propData.PropFitData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import utils.StringUtil;
   
   public class OneOrbmentStone
   {
      
      private var m_id:int;
      
      private var m_attrList:Array;
      
      private var m_attrObject:Array;
      
      private var m_color:int;
      
      private var m_level:int;
      
      private var m_describe:String;
      
      private var m_attrAdd:Array;
      
      private var m_groupId:int;
      
      private var m_secondColor:int;
      
      public function OneOrbmentStone(param1:Object)
      {
         var _loc9_:String = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         var _loc10_:int = 0;
         super();
         this.m_id = param1.ID;
         this.m_color = param1.Color;
         this.m_secondColor = param1.SndColor;
         this.m_level = param1.Level;
         this.m_groupId = param1.GroupId;
         var _loc3_:Array = String(param1.AttrList).split(";");
         this.m_attrList = [];
         this.m_attrObject = [];
         for each(_loc9_ in _loc3_)
         {
            _loc5_ = _loc9_.split(",");
            _loc4_ = int(_loc5_[0]);
            _loc6_ = int(_loc5_[1]);
            this.m_attrList[_loc4_] = _loc6_;
            if(_loc6_ > 0)
            {
               m_attrObject.push({
                  "color":_loc4_,
                  "count":_loc6_
               });
            }
         }
         m_describe = "";
         m_attrAdd = [];
         var _loc11_:PropFitData = GameData.g_propList.getProp(this.m_id) as PropFitData;
         if(_loc11_)
         {
            _loc8_ = _loc11_.descString;
            _loc7_ = 0;
            while(_loc7_ < _loc8_.length)
            {
               _loc2_ = StringUtil.extractStringToArray(_loc8_[_loc7_]);
               _loc10_ = int(SoulAttrCalculater.getAttrIdx(_loc2_[1]));
               if(_loc2_[0] == "ADD")
               {
                  m_describe += SoulAttrCalculater.ATTR_NAME[_loc10_] + ":+" + _loc2_[2] + "  ";
                  m_attrAdd[_loc10_] = int(_loc2_[2]);
               }
               else if(_loc2_[0] == "MUL")
               {
               }
               _loc7_++;
            }
         }
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get color() : int
      {
         return this.m_color;
      }
      
      public function get secondColor() : int
      {
         return this.m_secondColor;
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
      
      public function get describe() : String
      {
         return this.m_describe;
      }
      
      public function getAttrByColor(param1:int) : int
      {
         if(this.m_attrList[param1])
         {
            return this.m_attrList[param1];
         }
         return 0;
      }
      
      public function getAttrObjectByIndex(param1:int) : Object
      {
         if(param1 >= 0 && param1 < m_attrObject.length)
         {
            return m_attrObject[param1];
         }
         return {
            "color":1,
            "count":0
         };
      }
      
      public function getAttrAdd(param1:int) : int
      {
         return this.m_attrAdd[param1];
      }
      
      public function get groupId() : int
      {
         return this.m_groupId;
      }
   }
}

