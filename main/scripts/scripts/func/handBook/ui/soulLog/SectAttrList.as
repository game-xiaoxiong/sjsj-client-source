package func.handBook.ui.soulLog
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class SectAttrList
   {
      
      private var m_content:MovieClip;
      
      private var m_btnAttrHelp:SimpleButton;
      
      private var m_tipAttr:F_itemTip;
      
      private var m_attrVec:Vector.<SectAttrItem>;
      
      public function SectAttrList(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         this.m_content = param1;
         this.m_attrVec = new Vector.<SectAttrItem>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            this.m_attrVec.push(new SectAttrItem(this.m_content["fla_mcSectAttr" + _loc2_],_loc2_));
            _loc2_++;
         }
         this.m_btnAttrHelp = this.m_content["fla_btnHelp"] as SimpleButton;
         this.m_tipAttr = new F_itemTip(m_btnAttrHelp);
         this.m_tipAttr.tipWidth = 320;
         this.m_tipAttr.tipContent = "1、在流派内锁定等级为100级， 战力达到2200的对应武魂即可计入流派等级，流派等级达到要求可以解锁对应加成，二级解锁第一个词条，三级解锁第二个词条，四级解锁第三个词条\n\n2、流派加成只对流派内武魂生效，同一武魂拥有多个流派时，多个流派可同时生效\n\n3、生效武魂的品质越高，则计入流派内的流派点数越多，一般品质为1点，良为2点，优加为3点，极为5点。流派点数可以提升加成的效果";
      }
      
      public function resetData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = StringUtil.extractStringToIntArray(param1["Attr"]);
         _loc3_ = 0;
         while(_loc3_ < this.m_attrVec.length)
         {
            this.m_attrVec[_loc3_].resetData(_loc2_[_loc3_],param1["Id"]);
            _loc3_++;
         }
      }
   }
}

