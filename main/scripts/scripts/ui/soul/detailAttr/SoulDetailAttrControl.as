package ui.soul.detailAttr
{
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodData;
   import data.mentalMethod.MentalMethodStrenthenXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import newFunc.mentalMethod.MentalMethodControl;
   
   public class SoulDetailAttrControl
   {
      
      private static var m_instance:SoulDetailAttrControl;
      
      public var totalCount:int;
      
      private var m_atkList:Array;
      
      private var m_defList:Array;
      
      private var m_panel:SoulDetailAttrPanel;
      
      public function SoulDetailAttrControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : SoulDetailAttrControl
      {
         if(!m_instance)
         {
            m_instance = new SoulDetailAttrControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            this.initAttrTypeList();
            m_panel = new SoulDetailAttrPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function getAtkAttrList() : Array
      {
         if(!m_atkList)
         {
            initAttrTypeList();
         }
         return m_atkList;
      }
      
      public function getDefAttrList() : Array
      {
         if(!m_defList)
         {
            initAttrTypeList();
         }
         return m_defList;
      }
      
      private function initAttrTypeList() : void
      {
         var _loc2_:MentalMethodAttrXmlData = null;
         var _loc3_:int = 0;
         var _loc1_:Array = SoulModel.getInstance().getMentalMethodAttr().values();
         this.m_atkList = [];
         this.m_defList = [];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.id < 100)
            {
               if(_loc2_.attrType == 1)
               {
                  this.m_atkList.push(_loc2_);
               }
               else
               {
                  this.m_defList.push(_loc2_);
               }
            }
            _loc3_++;
         }
         this.m_atkList.sort(compare);
         this.m_defList.sort(compare);
         totalCount = this.m_atkList.length;
         if(this.m_defList.length > totalCount)
         {
            totalCount = this.m_defList.length;
         }
      }
      
      private function compare(param1:MentalMethodAttrXmlData, param2:MentalMethodAttrXmlData) : int
      {
         return param1.showSort - param2.showSort;
      }
      
      public function getAttrByEntryId(param1:int, param2:Boolean = true, param3:Array = null) : Number
      {
         var _loc11_:String = null;
         var _loc4_:MentalMethodData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc8_:int = 0;
         var _loc14_:MentalMethodStrenthenXmlData = null;
         var _loc10_:MentalMethodAttrXmlData = null;
         _loc6_ = 0;
         var _loc9_:Array = null;
         var _loc17_:Number = 0;
         var _loc5_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(!param3)
         {
            param3 = _loc5_.ball.mentalMethodList;
         }
         var _loc18_:int = 0;
         _loc9_ = [];
         var _loc16_:MentalMethodAttrXmlData = SoulModel.getInstance().getMentalMethodAttr().getValue(param1);
         _loc6_ = 0;
         while(_loc6_ < param3.length)
         {
            _loc11_ = param3[_loc6_];
            _lvl = _loc5_.ball.mentalMethodLvlList[_loc6_];
            if(_loc11_ != "")
            {
               _loc4_ = MentalMethodControl.getInstance().getMentalMethodData(_loc11_);
               _loc7_ = 0;
               while(_loc7_ < _loc4_.entryList.length)
               {
                  if(param1 == _loc4_.entryList[_loc7_])
                  {
                     _loc9_.push(MentalMethodControl.getInstance().getEntryAttrValue(_loc4_,param1,_lvl));
                  }
                  _loc7_++;
               }
            }
            _loc6_++;
         }
         _loc9_.sort(16);
         _loc7_ = 0;
         if(_loc7_ >= 0)
         {
            _loc8_ = _loc7_;
            while(_loc8_ < _loc9_.length)
            {
               _loc17_ += _loc9_[_loc8_];
               _loc8_++;
            }
         }
         var _loc15_:int = MentalMethodControl.getInstance().getMentalMethodStrenthenSuitLvl(_loc5_);
         var _loc12_:int = _loc15_ / 5;
         var _loc13_:int = _loc12_ * 5;
         if(_loc13_ > 0)
         {
            _loc14_ = SoulModel.getInstance().getMentalMethodStrenthen().getValue(_loc13_);
            _loc10_ = SoulModel.getInstance().getMentalMethodAttr().getValue(param1);
            _loc6_ = 0;
            while(_loc6_ < _loc14_.suitAttr.length)
            {
               _loc9_ = (_loc14_.suitAttr[_loc6_] as String).split(",");
               if(_loc10_.attr == _loc9_[1])
               {
                  _loc17_ += Number(_loc9_[2]);
               }
               _loc6_++;
            }
         }
         if(_loc17_ > _loc16_.checkValue)
         {
            _loc17_ = _loc16_.checkValue + Math.pow(_loc17_ - _loc16_.checkValue,_loc16_.valueB);
         }
         if(param2)
         {
            return _loc17_.toFixed(2);
         }
         return _loc17_;
      }
      
      public function getAttrLimitByEntryId(param1:int) : String
      {
         var _loc4_:String = null;
         var _loc2_:MentalMethodData = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = "";
         var _loc5_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc6_:Array = _loc5_.ball.mentalMethodList;
         var _loc9_:int = 0;
         var _loc3_:Array = [];
         var _loc7_:MentalMethodAttrXmlData = SoulModel.getInstance().getMentalMethodAttr().getValue(param1);
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc8_];
            _lvl = _loc5_.ball.mentalMethodLvlList[_loc8_];
            if(_loc4_ != "")
            {
               _loc2_ = MentalMethodControl.getInstance().getMentalMethodData(_loc4_);
               _loc10_ = 0;
               while(_loc10_ < _loc2_.entryList.length)
               {
                  if(param1 == _loc2_.entryList[_loc10_])
                  {
                     _loc3_.push(MentalMethodControl.getInstance().getEntryAttrValue(_loc2_,param1,_lvl));
                  }
                  _loc10_++;
               }
            }
            _loc8_++;
         }
         return _loc11_;
      }
   }
}

