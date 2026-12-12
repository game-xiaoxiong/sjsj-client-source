package func.handBook.ui.soulLog
{
   import flash.display.MovieClip;
   import func.handBook.HandBookModule;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class SectAttrItem
   {
      
      private static var SECT_ATTR_LVL:Array = [2,3,4];
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtAttrDesc:F_label;
      
      private var m_txtAttrProgress:F_label;
      
      private var m_txtAttrValue:F_label;
      
      public function SectAttrItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         this.m_txtAttrDesc = new F_label(this.m_content["fla_txtAttrDesc"]);
         this.m_txtAttrProgress = new F_label(this.m_content["fla_txtAttrProgress"]);
         this.m_txtAttrValue = new F_label(this.m_content["fla_txtAttrValue"]);
      }
      
      public function resetData(param1:int, param2:int) : void
      {
         var _loc13_:Array = null;
         var _loc12_:Number = NaN;
         var _loc5_:int = 0;
         var _loc9_:Object = HandBookModule.getInstance().sectAttrXmlDic[param1];
         this.m_txtAttrDesc.text = _loc9_["AttrName"];
         var _loc8_:int = HandBookModule.getInstance().getSoulSectLevel(param2);
         if(_loc8_ >= SECT_ATTR_LVL[this.m_index])
         {
            this.m_txtAttrProgress.htmlText = "<font color=\'#009900\'>(" + _loc8_ + "</font><font color=\'#009900\'>/" + SECT_ATTR_LVL[this.m_index] + ")</font>";
         }
         else
         {
            this.m_txtAttrProgress.htmlText = "<font color=\'#ff0000\'>(" + _loc8_ + "</font><font color=\'#ff0000\'>/" + SECT_ATTR_LVL[this.m_index] + ")</font>";
         }
         var _loc10_:int = HandBookModule.getInstance().getSoulSectTotalPoint(param2);
         var _loc4_:Array = StringUtil.extractStringToArrayInArray(_loc9_["List"]);
         var _loc11_:String = "";
         var _loc6_:String = "";
         var _loc7_:int = int(_loc9_["Persent"]);
         var _loc3_:int = getActiveIndex(_loc4_,_loc10_);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc13_ = _loc4_[_loc5_];
            if(_loc5_ == _loc3_ && _loc8_ >= SECT_ATTR_LVL[this.m_index])
            {
               _loc11_ += "<font color=\'#009900\'>" + _loc13_[0] + "</font>";
               _loc6_ += "<font color=\'#009900\'>" + _loc13_[1] + "</font>";
            }
            else
            {
               _loc11_ += _loc13_[0];
               _loc6_ += _loc13_[1];
            }
            if(_loc5_ != _loc4_.length - 1)
            {
               _loc11_ += "/";
               _loc6_ += "/";
            }
            _loc5_++;
         }
         if(_loc7_ == 1)
         {
            _loc11_ += "%";
         }
         this.m_txtAttrValue.htmlText = _loc11_ + "  (" + _loc6_ + " 风华值:" + _loc10_ + ")";
      }
      
      private function getActiveIndex(param1:Array, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = -1;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            if(param2 >= param1[_loc4_][1])
            {
               _loc3_ = _loc4_;
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

